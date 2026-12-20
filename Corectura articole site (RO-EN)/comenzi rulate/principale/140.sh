# 2026-12-04T05:22:06 | Check for script blocks and unusual contexts
cd "/e/Carte/BB/17 - Site Leadership/Principal" && PYTHONIOENCODING=utf-8 python - <<'EOF'
import re,glob,collections
c=collections.Counter(); ex={}
scripts=0
for p in glob.glob("ro/*.html")+glob.glob("en/*.html"):
    raw=open(p,encoding="utf-8",errors="replace").read()
    m=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",raw,re.S)
    if not m: continue
    s=m.group(1)
    if re.search(r"<script|<style",s,re.I): scripts+=1; print("SCRIPT/STYLE in",p)
    for k,t in enumerate(re.split(r"(<[^>]*>)",s)):
        if k%2: continue
        for mm in re.finditer(r"(.)(?=!)",t):
            ch=mm.group(1)
            if not ch.isalpha() and not ch.isspace() and ch not in "!?(>[": c[ch]+=1; ex.setdefault(ch,p+": "+t[max(0,mm.start()-20):mm.start()+5])
print(c); print("\n".join(ex.values()))
EOF
