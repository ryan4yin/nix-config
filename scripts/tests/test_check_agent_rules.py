from __future__ import annotations

import io
import tempfile
import unittest
from pathlib import Path

from scripts.check_agent_rules import RULES, check_budget, count_words


class CheckAgentRulesTest(unittest.TestCase):
    def test_within_budget_passes(self) -> None:
        with tempfile.TemporaryDirectory() as tmpdir:
            rules = Path(tmpdir) / "rules.md"
            rules.write_text("alpha beta gamma\n", encoding="utf-8")
            out, err = io.StringIO(), io.StringIO()
            code = check_budget(rules, max_words=5, stdout=out, stderr=err)
            self.assertEqual(code, 0)
            self.assertEqual(out.getvalue().strip(), "agent rules: 3/5 words")
            self.assertEqual(err.getvalue(), "")

    def test_exact_budget_passes(self) -> None:
        with tempfile.TemporaryDirectory() as tmpdir:
            rules = Path(tmpdir) / "rules.md"
            rules.write_text("one two three\n", encoding="utf-8")
            out, err = io.StringIO(), io.StringIO()
            code = check_budget(rules, max_words=3, stdout=out, stderr=err)
            self.assertEqual(code, 0)
            self.assertEqual(err.getvalue(), "")

    def test_over_budget_fails(self) -> None:
        with tempfile.TemporaryDirectory() as tmpdir:
            rules = Path(tmpdir) / "rules.md"
            rules.write_text("one two three four\n", encoding="utf-8")
            out, err = io.StringIO(), io.StringIO()
            code = check_budget(rules, max_words=3, stdout=out, stderr=err)
            self.assertEqual(code, 1)
            self.assertIn("agent rules: 4/3 words", out.getvalue())
            self.assertIn("exceeds its 3-word budget", err.getvalue())

    def test_counts_utf8_text(self) -> None:
        with tempfile.TemporaryDirectory() as tmpdir:
            rules = Path(tmpdir) / "rules.md"
            rules.write_text("scope — keep “UTF-8” clean\n", encoding="utf-8")
            self.assertEqual(count_words(rules), 5)

    def test_default_rules_path_exists(self) -> None:
        self.assertTrue(RULES.is_file())


if __name__ == "__main__":
    unittest.main()
