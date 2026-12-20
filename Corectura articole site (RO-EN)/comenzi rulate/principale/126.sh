# 2026-12-04T00:32:38 | Analyze class differences in unequal files
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python - <<'EOF'
import json,os,re
from pair import *
u=json.load(open("tagcheck_unequal.json",encoding="utf-8"))
def cls(p): m=re.search(r'class="([^"]*)"',re.match(r"<p\b[^>]*>",p).group(0)); return m.group(1) if m else ""
need=0; diffs={}
for en,nr,ne in u:
    pr=[x for x in all_pairs() if x["en"]==en][0]
    ep=[cls(p) for p in paras(sasa(read(os.path.join(EN,en))))]
    rp=[cls(p) for p in paras(sasa(read(os.path.join(RO,pr["ro"]))))]
    if sorted(set(ep))!=sorted(set(rp)) or ep.count("text_obisnuit2")!=rp.count("text_obisnuit2"):
        need+=1; diffs[en]=(pr["ro"],len(rp),len(ep),rp.count("text_obisnuit2"),ep.count("text_obisnuit2"))
print(len(u),"unequal;",need,"with class-set/obisnuit2-count differences")
for k,v in list(diffs.items())[:60]: print(k,v)
json.dump(diffs,open("tag_unequal_diffs.json","w",encoding="utf-8"),indent=0,ensure_ascii=False)
EOF
