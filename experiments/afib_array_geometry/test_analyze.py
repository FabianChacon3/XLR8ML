"""Negative tests for missing, malformed, and duplicate simulation records."""
import importlib.util
import json
import re
import shutil
import tempfile
import unittest
from verify_campaign import validate_matrix
from pathlib import Path

HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location("analyze",HERE/"analyze.py")
analyze=importlib.util.module_from_spec(spec)
spec.loader.exec_module(analyze)


class ValidationTests(unittest.TestCase):
    def setUp(self):
        self.temp=tempfile.TemporaryDirectory()
        self.folder=Path(self.temp.name)/"cnn4_at"/"test"
        self.folder.mkdir(parents=True)
        original=HERE/"results"/"A"/"cnn4_at"/"6359908c"
        for name in ("simulation.log","manifest.json"):
            shutil.copyfile(original/name,self.folder/name)
        self.log=(self.folder/"simulation.log").read_text()

    def tearDown(self):
        self.temp.cleanup()

    def check_bad(self,text):
        (self.folder/"simulation.log").write_text(text)
        with self.assertRaises((AssertionError,ValueError)):
            analyze.parse(self.folder)

    def test_valid(self):
        self.assertEqual(analyze.parse(self.folder)["cycles"],292458)

    def test_truncated_diagnostic(self):
        self.check_bad(re.sub(r"(AFIB_RTL_DIAG,[\d,]+),\d+",r"\1",self.log))

    def test_truncated_memory(self):
        self.check_bad(re.sub(r"(GEOMETRY_MEMORY,[\d,]+),\d+",r"\1",self.log))

    def test_missing_sample(self):
        self.check_bad(re.sub(r"^CNN4_SAMPLE,1,.*\n","",self.log,flags=re.M))

    def test_duplicate_sample(self):
        self.check_bad(self.log.replace("CNN4_SAMPLE,1,","CNN4_SAMPLE,0,"))

    def test_duplicate_summary(self):
        line=next(x for x in self.log.splitlines() if x.startswith("CNN4_AT_SUMMARY,"))
        self.check_bad(self.log+"\n"+line+"\n")

    def test_duplicate_counters(self):
        line=next(x for x in self.log.splitlines() if "AFIB_RTL_DIAG," in x)
        self.check_bad(self.log+"\n"+line+"\n")

    def test_missing_profile(self):
        manifest=json.loads((self.folder/"manifest.json").read_text())
        manifest.update(schema=2,profile=True)
        (self.folder/"manifest.json").write_text(json.dumps(manifest))
        self.check_bad(self.log)

    def test_assertion_failure(self):
        self.check_bad(self.log+"\nFailure: negative fixture\n")

    def test_campaign_matrix(self):
        records=[dict(variant=v,target=t,profile=p) for v in "ABC"
                 for t in ("cnn1_reg","cnn4_at","har_at") for p in (False,True)]
        validate_matrix(records)
        with self.assertRaises(ValueError):
            validate_matrix(records[:-1])
        with self.assertRaises(ValueError):
            validate_matrix(records+[records[0]])


if __name__=="__main__":
    unittest.main()
