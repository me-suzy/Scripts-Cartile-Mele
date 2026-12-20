"""python show.py batch_001        -> list articles in batch
   python show.py batch_001 3      -> print article #3 (RO paragraphs R*, EN paragraphs E*)"""
import os, sys, json
OUT = os.path.dirname(os.path.abspath(__file__))
sys.stdout.reconfigure(encoding="utf-8")
b = json.load(open(os.path.join(OUT, "batches", sys.argv[1] + ".json"), encoding="utf-8"))
if len(sys.argv) == 2:
    for i, it in enumerate(b):
        print(i, it["en"], "<-", it["ro"], "" if it["back_ok"] else "[WARNING: RO page's EN flag points elsewhere]",
              "RO=%d EN=%d paras" % (len(it["ro_paras"]), len(it["en_paras"])))
else:
    it = b[int(sys.argv[2])]
    print("##### ARTICLE en=%s ro=%s" % (it["en"], it["ro"]))
    print("--- RO ---")
    for j, x in enumerate(it["ro_paras"]): print("R%d: %s" % (j, x.strip()))
    print("--- EN ---")
    for j, x in enumerate(it["en_paras"]): print("E%d: %s" % (j, x.strip()))
