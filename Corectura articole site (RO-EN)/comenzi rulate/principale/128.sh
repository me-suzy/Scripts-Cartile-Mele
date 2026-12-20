# 2026-12-04T00:34:48 | Find fixes that removed author's spaces
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python - <<'EOF'
import re
cands=[]
for line in open("ro_fixes.log",encoding="utf-8"):
    p=line.rstrip("\n").split("\t")
    if len(p)<5: continue
    f,old,new=p[1],p[2],p[4]
    rest=new
    for w,m in re.findall(r"(\S+) ([!?])",old):
        w=re.sub(r"^.*?([^\s<>]+)$",r"\1",w)
        if (w+m) in rest and (w+" "+m) not in rest: rest=rest.replace(w+m,w+" "+m)
    if rest!=new: cands.append((f,new,rest))
print(len(cands))
for c in cands: print(c[0],"|",c[1][-60:],"=>",c[2][-60:])
import json; json.dump([{"ro":f,"old":n,"new":r} for f,n,r in cands],open("revert_spaces.json","w",encoding="utf-8"),ensure_ascii=False,indent=0)
EOF
