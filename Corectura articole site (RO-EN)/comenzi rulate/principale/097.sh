# 2026-12-03T12:04:19 | Apply pending corrections to converted file by position
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'PYEOF'
import json,re,os
from pair import EN
fn="you-have-no-right-over-me.html"
corr=json.load(open("corrections/R024/"+fn+".json.pending_encoding",encoding="utf-8"))
p=os.path.join(EN,fn); t=open(p,"rb").read().decode("utf-8")
m=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",t,re.S); s=m.group(1)
ps=list(re.finditer(r"<p\b[^>]*>.*?</p>",s,re.S))
out=s; 
for k in sorted(corr,key=lambda k:-int(k.lstrip("E"))):
    i=int(k.lstrip("E")); e=ps[i]
    tag=re.match(r"<p\b[^>]*>",e.group(0)).group(0)
    new=corr[k].strip(); new=tag+new[len(re.match(r"<p\b[^>]*>",new).group(0)):]
    out=out[:e.start()]+new+out[e.end():]
open(p,"wb").write((t[:m.start(1)]+out+t[m.end(1):]).encode("utf-8"))
print("applied",len(corr),"paragraphs; FFFD left:",(t[:m.start(1)]+out+t[m.end(1):]).count("�"))
os.rename("corrections/R024/"+fn+".json.pending_encoding","corrections/R024/"+fn+".json.applied_manually")
PYEOF
