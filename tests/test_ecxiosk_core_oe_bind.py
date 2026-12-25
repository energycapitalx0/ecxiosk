#!/usr/bin/env python3
import json, unittest
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
class T(unittest.TestCase):
    def test_stacks(self):
        p=ROOT/"oe/core/CORE-OE-STACKS-QTRUST-ECXIOSK-THIRE-CO.json"
        d=json.loads(p.read_text())
        self.assertEqual(len(d["stacks"]), 4)
        self.assertFalse(d["live_dispatch"])
        self.assertIn("https://github.com/energycapitalx0/ecxiosk", d.get("sibling_substrates") or d.get("sibling_substrates") or [])
    def test_bind_md(self):
        files=list((ROOT/"estate-bind").glob("ECXIOSX-CORE-OE-*-REPO-BIND-*.md"))
        self.assertTrue(files)
    def test_markers_receipt(self):
        # markers file on floor only; local bind present
        self.assertTrue((ROOT/"oe/core/SUBSTRATE-BIND.json").is_file())
if __name__=="__main__":
    unittest.main()
