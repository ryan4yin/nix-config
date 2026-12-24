import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import yaml
from pin_gke_account import pin

CONFIG = """apiVersion: v1
kind: Config
current-context: other
contexts:
- name: target
  context: {cluster: demo, user: first}
- name: other
  context: {cluster: demo, user: second}
users:
- name: first
  user:
    exec:
      command: gke-gcloud-auth-plugin
      args: null
      env: null
- name: second
  user: {exec: {command: gke-gcloud-auth-plugin, args: [--account=other@example.invalid]}}
"""
EMAIL = "test@example.invalid"


class PinTest(unittest.TestCase):
    def test_formats(self):
        for line in [
            "",
            "      args: null\n",
            "      args: []\n",
            "      args: [--project=demo]\n",
            "      args:\n      - --project=demo # keep\n",
        ]:
            with self.subTest(line=line):
                text = CONFIG.replace("      args: null\n", line)
                expected = yaml.safe_load(text)
                plugin = expected["users"][0]["user"]["exec"]
                plugin["args"] = ["--account", EMAIL] + (plugin.get("args") or [])
                result = pin(text, "target", EMAIL)
                self.assertEqual(yaml.safe_load(result), expected)
                self.assertEqual(pin(result, "target", EMAIL), result)
                if "# keep" in text:
                    self.assertIn("# keep", result)
        self.assertEqual(pin(CONFIG, "other", "other@example.invalid"), CONFIG)

    def test_refusals(self):
        for old, new in [
            ("user: second", "user: first"),
            ("target", "unknown"),
            ("gke-gcloud-auth-plugin", "aws"),
            ("args: null", "args: [--account=other@example.invalid]"),
            ("args: null", "args: [--use_application_default_credentials]"),
            ("args: null", "args: [--impersonate_service_account=x]"),
            ("env: null", "env: [{name: CUSTOM, value: demo}]"),
        ]:
            with self.subTest(new=new), self.assertRaises((ValueError, KeyError)):
                pin(CONFIG.replace(old, new), "target", EMAIL)

    def test_cli(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "config"
            path.write_text(CONFIG)
            cmd = [
                sys.executable,
                str(Path(__file__).with_name("pin_gke_account.py")),
                "--kubeconfig",
                str(path),
                "--context",
                "target",
                "--account",
                EMAIL,
            ]
            subprocess.run(cmd, check=True, timeout=5)
            self.assertEqual(path.read_text(), CONFIG)
            subprocess.run([*cmd, "--apply"], check=True, timeout=5)
            self.assertEqual(path.read_text(), pin(CONFIG, "target", EMAIL))
            self.assertEqual(path.stat().st_mode & 0o777, 0o600)
            inode = path.stat().st_ino
            subprocess.run([*cmd, "--apply"], check=True, timeout=5)
            self.assertEqual(path.stat().st_ino, inode)
