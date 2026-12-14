from __future__ import annotations

import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[4]
GENERATOR = ROOT / "skills" / "sd5-web-verify" / "scripts" / "generate_manifest.py"


class ManifestIntegrityTests(unittest.TestCase):
    def setUp(self) -> None:
        self.temp = tempfile.TemporaryDirectory()
        self.root = Path(self.temp.name)
        self.framework = self.root / "SithasoDaisy5.b4j"
        self.demo = self.root / "demo"
        self.skill = self.root / "sithasodaisy5"
        self.data = self.root / "component-provenance.json"
        self.framework.write_text(
            "B4J=true\nModule1=SDUI5Example\nModule2=UIShared\n",
            encoding="utf-8",
        )
        self.demo.mkdir()
        (self.skill / "components").mkdir(parents=True)
        (self.skill / "references").mkdir()
        (self.skill / "components" / "SDUI5Example.md").write_text("# Example\n", encoding="utf-8")
        (self.skill / "components" / "UIShared.md").write_text("# UIShared\n", encoding="utf-8")

    def tearDown(self) -> None:
        self.temp.cleanup()

    def run_generator(self) -> subprocess.CompletedProcess[str]:
        return subprocess.run(
            [
                sys.executable,
                str(GENERATOR),
                "--framework-project",
                str(self.framework),
                "--demo-folder",
                str(self.demo),
                "--skill-folder",
                str(self.skill),
                "--data",
                str(self.data),
            ],
            capture_output=True,
            text=True,
            check=False,
        )

    def test_missing_source_data_fails_without_writing_manifest(self) -> None:
        result = self.run_generator()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("Required source component data does not exist", result.stderr)
        self.assertFalse((self.skill / "references" / "component-manifest.md").exists())

    def test_incomplete_provenance_fails_instead_of_emitting_zero_counts(self) -> None:
        self.data.write_text(json.dumps({"components": {}}), encoding="utf-8")
        result = self.run_generator()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("missing registered modules: SDUI5Example, UIShared", result.stderr)
        self.assertFalse((self.skill / "references" / "component-manifest.md").exists())

    def test_complete_source_provenance_generates_verified_counts(self) -> None:
        self.data.write_text(
            json.dumps(
                {
                    "components": {
                        "SDUI5Example": {
                            "counts": {"props": 2, "events": 1},
                            "designer-classes": ["btn"],
                        },
                        "UIShared": {
                            "counts": {"props": 0, "events": 0},
                            "designer-classes": [],
                        },
                    }
                }
            ),
            encoding="utf-8",
        )
        (self.demo / "pgExample.bas").write_text(
            "Dim example As SDUI5Example\n",
            encoding="utf-8",
        )
        result = self.run_generator()
        self.assertEqual(result.returncode, 0, result.stderr)
        manifest = (self.skill / "references" / "component-manifest.md").read_text(
            encoding="utf-8"
        )
        self.assertIn("| SDUI5Example | 2 | 1 | btn |", manifest)
        self.assertIn("| UIShared |", manifest)


if __name__ == "__main__":
    unittest.main()
