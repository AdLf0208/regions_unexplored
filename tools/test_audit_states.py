#!/usr/bin/env python3
"""Tests for `tools/audit_states.py` - blockstate states vs block declarations.

The fixtures are trimmed copies of the real shapes: a blockstate whose
variants key on a property the template does not have is exactly
`salmonberry_bush` (variants `age=0..3`, the `minecraft:poppy` template is
stateless), and the multipart shapes are the ones the carried files use
(`flower_amount=1|2`, `half=lower` under `OR`).

Run: `python3 -m unittest discover -s ports/regions_unexplored/tools -p 'test_*.py'`
"""

from __future__ import annotations

import json
import os
import tempfile
import unittest
from pathlib import Path

import audit_states as audit

MOD = "regions_unexplored"


def facts() -> dict:
    """A tiny prepared table: a stateless poppy and a 0..3 age bush."""
    states = [
        ["minecraft:air", False, False, "Block{minecraft:air}", {"id": "minecraft:air"}],
        ["minecraft:poppy", False, False, "Block{minecraft:poppy}",
         {"id": "minecraft:poppy"}],
    ]
    defaults = {"minecraft:air": 0, "minecraft:poppy": 1}
    for age in range(4):
        states.append([
            "minecraft:sweet_berry_bush", False, False,
            f"Block{{minecraft:sweet_berry_bush}}[age={age}]",
            {"id": "minecraft:sweet_berry_bush", "properties": {"age": str(age)}},
        ])
    defaults["minecraft:sweet_berry_bush"] = 2
    return {"states": states, "defaults": defaults}


def write_tree(root: Path, declarations: dict[str, dict], blockstates: dict[str, dict]) -> Path:
    content = root / "content"
    (content / f"data/{MOD}/horizon/block").mkdir(parents=True)
    (content / f"assets/{MOD}/blockstates").mkdir(parents=True)
    for name, decl in declarations.items():
        (content / f"data/{MOD}/horizon/block/{name}.json").write_text(json.dumps(decl))
    for name, bs in blockstates.items():
        (content / f"assets/{MOD}/blockstates/{name}.json").write_text(json.dumps(bs))
    return content


class ParseKey(unittest.TestCase):
    def test_single_property(self):
        self.assertEqual(audit.parse_key("age=0"), {"age": ({"0"}, False)})

    def test_alternatives_and_negation(self):
        got = audit.parse_key("facing=north|south,waterlogged=!true")
        self.assertEqual(got["facing"], ({"north", "south"}, False))
        self.assertEqual(got["waterlogged"], ({"true"}, True))

    def test_empty_key_is_the_default_state(self):
        self.assertEqual(audit.parse_key(""), {})


class ExpandWhen(unittest.TestCase):
    def test_or_expands_to_one_condition_per_alternative(self):
        when = {"OR": [{"half": "lower"}, {"half": "upper"}]}
        self.assertEqual(
            audit.expand_when(when), [{"half": ({"lower"}, False)}, {"half": ({"upper"}, False)}]
        )

    def test_and_merges_its_parts(self):
        when = {"AND": [{"facing": "north"}, {"flower_amount": ["1", "2|3"]}]}
        got = audit.expand_when(when)
        self.assertEqual(got, [{"facing": ({"north"}, False),
                                "flower_amount": ({"1", "2", "3"}, False)}])

    def test_absent_when_always_applies(self):
        self.assertEqual(audit.expand_when(None), [{}])


class Matches(unittest.TestCase):
    def test_positive(self):
        self.assertTrue(audit.matches({"age": ({"1", "2"}, False)}, {"age": "2"}))
        self.assertFalse(audit.matches({"age": ({"1", "2"}, False)}, {"age": "3"}))

    def test_negated(self):
        self.assertTrue(audit.matches({"age": ({"3"}, True)}, {"age": "0"}))
        self.assertFalse(audit.matches({"age": ({"3"}, True)}, {"age": "3"}))

    def test_a_property_the_block_lacks_never_matches(self):
        self.assertFalse(audit.matches({"age": ({"0"}, True)}, {}))


class DeclaredProperties(unittest.TestCase):
    def test_template_defaults(self):
        self.assertEqual(audit.template_properties(facts(), "minecraft:sweet_berry_bush"),
                         {"age": {"0", "1", "2", "3"}})
        self.assertEqual(audit.declared_default(facts(), {"template": "minecraft:sweet_berry_bush"}),
                         {"age": "0"})

    def test_declaration_states_are_added(self):
        decl = {"template": "minecraft:poppy",
                "state_properties": {"age": {"type": "enum", "values": ["0", "1", "2", "3"]},
                                     "smouldering": {"type": "boolean"}},
                "default_state": {"age": "2"}}
        props = audit.declared_properties(facts(), decl)
        self.assertEqual(props["age"], {"0", "1", "2", "3"})
        self.assertEqual(props["smouldering"], {"true", "false"})
        self.assertEqual(audit.declared_default(facts(), decl), {"age": "2"})


class AuditBlock(unittest.TestCase):
    def test_missing_property_is_reported(self):
        blockstate = {"variants": {f"age={a}": {"model": f"x:stage{a}"} for a in range(4)}}
        problems = audit.audit_block(
            "salmonberry_bush", {"template": "minecraft:poppy"}, blockstate, facts())
        self.assertIn("missing-property age", problems)
        self.assertTrue(any(p.startswith("unmatched-default ") for p in problems))

    def test_declaring_the_state_clears_it(self):
        blockstate = {"variants": {f"age={a}": {"model": f"x:stage{a}"} for a in range(4)}}
        decl = {"template": "minecraft:poppy",
                "state_properties": {"age": {"type": "enum", "values": ["0", "1", "2", "3"]}},
                "default_state": {"age": "0"}}
        self.assertEqual(audit.audit_block("salmonberry_bush", decl, blockstate, facts()), [])

    def test_unknown_value_is_reported(self):
        blockstate = {"variants": {"age=0": {"model": "x:0"}, "age=9": {"model": "x:9"}}}
        problems = audit.audit_block("bush", {"template": "minecraft:sweet_berry_bush"},
                                     blockstate, facts())
        self.assertIn("unknown-value age=9", problems)

    def test_multipart_default_matches_an_unconditional_part(self):
        blockstate = {"multipart": [
            {"apply": {"model": "x:base"}},
            {"when": {"OR": [{"age": "1"}, {"age": "2"}]}, "apply": {"model": "x:mid"}},
        ]}
        self.assertEqual(
            audit.audit_block("bush", {"template": "minecraft:sweet_berry_bush"}, blockstate, facts()),
            [])


class CheckTree(unittest.TestCase):
    def tree(self, tmp: Path, decl: dict, blockstate: dict, prepared: Path) -> Path:
        (prepared / "facts.json").parent.mkdir(parents=True, exist_ok=True)
        (prepared / "facts.json").write_text(json.dumps(facts()))
        return write_tree(tmp, {"bush": decl}, {"bush": blockstate})

    def test_an_unlisted_problem_fails(self):
        with tempfile.TemporaryDirectory() as tmp:
            content = self.tree(Path(tmp), {"template": "minecraft:poppy"},
                                {"variants": {"age=0": {"model": "x:0"}}}, Path(tmp) / "prepared")
            problems = audit.check_tree(content, Path(tmp) / "prepared")
            self.assertTrue(any("bush: missing-property age" in p for p in problems), problems)

    def test_a_listed_and_still_broken_block_passes(self):
        saved = dict(audit.KNOWN_GAPS)
        audit.KNOWN_GAPS["bush"] = "test"
        try:
            with tempfile.TemporaryDirectory() as tmp:
                content = self.tree(Path(tmp), {"template": "minecraft:poppy"},
                                    {"variants": {"age=0": {"model": "x:0"}}},
                                    Path(tmp) / "prepared")
                self.assertEqual(audit.check_tree(content, Path(tmp) / "prepared"), [])
        finally:
            audit.KNOWN_GAPS.clear()
            audit.KNOWN_GAPS.update(saved)

    def test_a_listed_but_clean_block_fails(self):
        saved = dict(audit.KNOWN_GAPS)
        audit.KNOWN_GAPS["bush"] = "test"
        try:
            with tempfile.TemporaryDirectory() as tmp:
                content = self.tree(Path(tmp), {"template": "minecraft:sweet_berry_bush"},
                                    {"variants": {"age=0": {"model": "x:0"}}},
                                    Path(tmp) / "prepared")
                problems = audit.check_tree(content, Path(tmp) / "prepared")
                self.assertTrue(any("clean now" in p for p in problems), problems)
        finally:
            audit.KNOWN_GAPS.clear()
            audit.KNOWN_GAPS.update(saved)


class ThePortTree(unittest.TestCase):
    """The real carried tree: only the recorded gaps may remain."""

    def test_no_known_gaps_remain(self):
        # The table is exact in both directions (an entry that is clean now
        # fails the audit), so an empty table is the family's completion
        # contract: every blockstate of the port fits its declaration.
        self.assertEqual(audit.KNOWN_GAPS, {},
                         "every recorded state gap must be fixed and removed")

    def test_only_recorded_gaps(self):
        port = Path(__file__).resolve().parent.parent
        prepared = Path(os.environ.get(
            "HORIZON_RES", "/home/adlf/Desktop/horizon/.local/horizon-client/26.3"))
        if not (prepared / "facts.json").exists():
            self.skipTest(f"prepared 26.3 root not present: {prepared}")
        self.assertEqual(audit.check_tree(port / "content" / "carry", prepared), [])


if __name__ == "__main__":
    unittest.main()
