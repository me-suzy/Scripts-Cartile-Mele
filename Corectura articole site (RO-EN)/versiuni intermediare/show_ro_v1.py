"""python show_ro.py <batch>      -> list RO articles
   python show_ro.py <batch> N    -> print RO paragraphs of article N"""
import os, sys, json
OUT = os.path.dirname(os.path.abspath(__file__))
sys.stdout.reconfigure(encoding="utf-8")
b = json.load(open(os.path.join(OUT, "batches", sys.argv[1].replace(".json", "") + ".json"), encoding="utf-8"))
if len(sys.argv) == 2:
    for i, it in enumerate(b): print(i, it["ro"], "(EN:", it["en"] + ")", len(it["ro_paras"]), "paras")
else:
    it = b[int(sys.argv[2])]
    print("##### RO ARTICLE", it["ro"])
    for j, x in enumerate(it["ro_paras"]): print("R%d: %s" % (j, x.strip()))
