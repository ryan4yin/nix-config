#!/usr/bin/env python3
"""Fail when the always-loaded agent rules exceed their word budget."""

from __future__ import annotations

import sys
from pathlib import Path
from typing import TextIO

MAX_WORDS = 3000
ROOT = Path(__file__).resolve().parents[1]
RULES = ROOT / "agents" / "global-rules.md"


def count_words(path: Path) -> int:
    return len(path.read_text(encoding="utf-8").split())


def check_budget(
    path: Path = RULES,
    max_words: int = MAX_WORDS,
    *,
    stdout: TextIO | None = None,
    stderr: TextIO | None = None,
) -> int:
    out = sys.stdout if stdout is None else stdout
    err = sys.stderr if stderr is None else stderr
    words = count_words(path)
    try:
        label = path.relative_to(ROOT)
    except ValueError:
        label = path
    print(f"agent rules: {words}/{max_words} words", file=out)
    if words > max_words:
        print(f"error: {label} exceeds its {max_words}-word budget", file=err)
        return 1
    return 0


def main() -> int:
    return check_budget()


if __name__ == "__main__":
    raise SystemExit(main())
