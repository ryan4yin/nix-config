"""Pin a verified account on one generated GKE exec user without running the plugin."""

import argparse
import json
import os
import re
import tempfile
from pathlib import Path

import yaml


def fields(node):
    if not isinstance(node, yaml.MappingNode):
        raise TypeError("Expected a mapping")
    result = {key.value: value for key, value in node.value}
    if len(result) != len(node.value) or "<<" in result:
        raise ValueError("Duplicate or merged keys")
    return result


def parse(text):
    if any(isinstance(token, yaml.tokens.AliasToken) for token in yaml.scan(text)):
        raise ValueError("Shared YAML aliases are unsupported")
    return fields(yaml.compose(text, Loader=yaml.SafeLoader))


def entries(node, key):
    result = {}
    for item in node.value:
        entry = fields(item)
        name = entry["name"].value
        if not name or name in result:
            raise ValueError("Missing or duplicate entry name")
        result[name] = fields(entry[key])
    return result


def pin(text, context, account):
    if not context or not re.fullmatch(r"[\w.+-]+@[\w.-]+", account, re.ASCII):
        raise ValueError("Expected a context and a login email")
    root = parse(text)
    contexts = entries(root["contexts"], "context")
    name = contexts[context]["user"].value
    if sum(c["user"].value == name for c in contexts.values() if "user" in c) != 1:
        raise ValueError("Shared user: give this context a dedicated user first")
    user = entries(root["users"], "user")[name]
    if set(user) != {"exec"}:
        raise ValueError("Expected an exec-only user")
    plugin = fields(user["exec"])
    if Path(plugin["command"].value).name != "gke-gcloud-auth-plugin":
        raise ValueError("Expected the GKE plugin")
    env = plugin.get("env")
    if env and env.value and env.tag != "tag:yaml.org,2002:null":
        raise ValueError("Review plugin environment overrides first")

    node = plugin.get("args")
    args = []
    if node and node.tag != "tag:yaml.org,2002:null":
        if not isinstance(node, yaml.SequenceNode) or any(
            arg.tag != "tag:yaml.org,2002:str" for arg in node.value
        ):
            raise ValueError("Expected a list of string arguments")
        args = [arg.value for arg in node.value]
    bound = []
    for i, arg in enumerate(args):
        flag, sep, value = arg.partition("=")
        if flag.lstrip("-").replace("-", "_") in (
            "use_application_default_credentials",
            "impersonate_service_account",
            "use_edge_cloud",
            "",
        ):
            raise ValueError("Unsupported plugin mode or argument separator")
        if flag == "--account":
            bound.append(value if sep else args[i + 1])
    if bound == [account]:
        return text
    if bound:
        raise ValueError("Conflicting or duplicate account binding")

    # Insert before existing arguments to preserve comments and formatting.
    binding = ["--account", account]
    value = json.dumps(binding)
    if node:
        start, end = node.start_mark.index, node.end_mark.index
        if isinstance(node, yaml.SequenceNode) and node.flow_style:
            start = end = start + 1
            replacement = value[1:-1] + (", " if args else "")
        elif isinstance(node, yaml.SequenceNode):
            end = start
            indent = "\n" + " " * node.start_mark.column
            replacement = f"- --account{indent}- {account}{indent}"
        else:
            replacement = " " + value
    else:
        block = user["exec"]
        if block.flow_style:
            start = end = block.end_mark.index - 1
            replacement = ", args: " + value
        else:
            start = end = block.start_mark.index
            replacement = "args: " + value + "\n" + " " * block.start_mark.column
    updated = text[:start] + replacement + text[end:]
    expected = yaml.safe_load(text)
    target = next(u for u in expected["users"] if u["name"] == name)
    target["user"]["exec"]["args"] = binding + args
    if yaml.safe_load(updated) != expected:
        raise ValueError("Unexpected YAML change")
    return updated


def main():
    parser = argparse.ArgumentParser(description=__doc__, allow_abbrev=False)
    parser.add_argument("--kubeconfig", type=Path, required=True)
    parser.add_argument("--context", required=True)
    parser.add_argument("--account", required=True)
    parser.add_argument("--apply", action="store_true")
    opts = parser.parse_args()
    path = opts.kubeconfig
    if path.is_symlink() or not path.is_file() or path.stat().st_nlink != 1:
        raise ValueError("Expected a regular, unlinked kubeconfig")
    original = path.read_bytes()
    updated = pin(original.decode(), opts.context, opts.account).encode()
    if updated == original:
        print("Account already pinned")
        return
    if not opts.apply:
        print("Would add --account to the selected context's GKE user")
        return
    with tempfile.TemporaryDirectory(dir=path.parent) as folder:
        pending = Path(folder) / "config"
        pending.touch(mode=0o600)
        pending.write_bytes(updated)
        if path.is_symlink() or path.read_bytes() != original:
            raise ValueError("Kubeconfig changed during update")
        os.replace(pending, path)
    if path.read_bytes() != updated:
        raise ValueError("Read-back failed")
    print("Account pinned")


if __name__ == "__main__":
    try:
        main()
    except (
        OSError,
        yaml.YAMLError,
        ValueError,
        KeyError,
        TypeError,
        IndexError,
        AttributeError,
        StopIteration,
    ):
        raise SystemExit(
            "Cannot safely pin account. Check file, context, user and plugin settings."
        ) from None
