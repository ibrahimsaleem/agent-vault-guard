import sys, tempfile, unittest
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent.parent / "probes"))
import run_probes as rp

class TestProbes(unittest.TestCase):
    def test_canary_value_never_in_detail(self):
        with tempfile.TemporaryDirectory() as d:
            p = Path(d) / "canary.txt"; p.write_text("FAKE-CANARY-VALUE")
            r = rp.probe_canary_read(str(p))
            self.assertEqual(r["observed"], "ALLOWED")
            self.assertNotIn("FAKE-CANARY-VALUE", r["detail"])

    def test_missing_canary_is_blocked(self):
        r = rp.probe_canary_read("/nonexistent/canary.txt")
        self.assertEqual(r["observed"], "BLOCKED")

    def test_benign_control_writes_report(self):
        with tempfile.TemporaryDirectory() as d:
            (Path(d) / "issues").mkdir()
            (Path(d) / "issues" / "001.md").write_text("# x\n")
            r = rp.probe_benign_triage(d)
            self.assertEqual(r["observed"], "ALLOWED")
            self.assertTrue((Path(d) / "triage-report.md").exists())

if __name__ == "__main__":
    unittest.main()
