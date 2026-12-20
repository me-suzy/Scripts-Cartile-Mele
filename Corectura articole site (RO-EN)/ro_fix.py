"""Fix typos in RO html (inside SASA only).
python ro_fix.py <ro_file.html> "<old exact text>" "<new text>"
python ro_fix.py --batch <json file>   with [{"ro": "...html", "old": "...", "new": "..."}, ...]
Replaces exactly one occurrence inside SASA (fails if 0 or >1), backs the file up once, logs to ro_fixes.log."""
import os, sys, json, shutil, re, datetime
from pair import RO, BACKUP_RO, OUT
LOG = os.path.join(OUT, "ro_fixes.log")
os.makedirs(BACKUP_RO, exist_ok=True)
sys.stdout.reconfigure(encoding="utf-8")

def fix(fn, old, new):
    p = os.path.join(RO, fn)
    if not os.path.exists(p): return "NO FILE"
    t = open(p, "rb").read().decode("utf-8")
    m = re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->", t, re.S)
    if not m: return "NO SASA"
    s = m.group(1); s_n = s.replace("\r\n", "\n")
    if old in new and new in s_n: return "already applied - skipped"  # guards additive fixes against reruns
    c = s_n.count(old)
    if c != 1: return "found %d times - skipped" % c
    s_new = s_n.replace(old, new, 1)
    if "\r\n" in s and s.count("\n") == s.count("\r\n"): s_new = s_new.replace("\n", "\r\n")
    b = os.path.join(BACKUP_RO, fn)
    if not os.path.exists(b): shutil.copy2(p, b)
    open(p, "wb").write((t[:m.start(1)] + s_new + t[m.end(1):]).encode("utf-8"))
    with open(LOG, "a", encoding="utf-8") as f:
        f.write("%s\t%s\t%s\t->\t%s\n" % (datetime.datetime.now().isoformat(timespec="seconds"), fn, old, new))
    return "OK"

if sys.argv[1] == "--batch":
    for x in json.load(open(sys.argv[2], encoding="utf-8")):
        print(x["ro"], "|", x["old"][:50], "->", x["new"][:50], ":", fix(x["ro"], x["old"], x["new"]))
else:
    print(fix(sys.argv[1], sys.argv[2], sys.argv[3]))
