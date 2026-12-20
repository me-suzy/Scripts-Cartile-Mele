# 2026-12-04T05:21:55 | Dry run: add space before every exclamation mark
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > excl_space.py <<'EOF'
"""Author's rule: always a plain space before '!' in visible text (RO and EN), inside SASA only.
python excl_space.py [--fix]"""
import os,re,sys,shutil,glob
from pair import EN,RO,BACKUP_EN,BACKUP_RO
sys.stdout.reconfigure(encoding="utf-8")
FIX="--fix" in sys.argv
INLINE_CLOSE=re.compile(r"</(em|strong|span|a|i|b|u)>$",re.I)
def fix_sasa(s):
    parts=re.split(r"(<[^>]*>)",s)   # text nodes at even indexes
    n=0; prev_text=""
    for k in range(0,len(parts),2):
        t=parts[k]
        # inside text: non-space, not '!' or '?', followed by '!'
        t2,c=re.subn(r"(?<=[^\s!?(\[>])!", " !", t); n+=c
        # text node starting with '!' right after an inline closing tag that follows a non-space char
        if t2.startswith("!") and k>0 and INLINE_CLOSE.search(parts[k-1]) and prev_text and not prev_text[-1].isspace():
            t2=" "+t2; n+=1
        parts[k]=t2
        if t2.strip(): prev_text=t2
    return "".join(parts),n
tot=files=0; samples=[]
for d,bk in ((RO,BACKUP_RO),(EN,BACKUP_EN)):
    for p in glob.glob(os.path.join(d,"*.html")):
        raw=open(p,"rb").read().decode("utf-8",errors="replace")
        m=re.search(r"<!-- SASA-1 -->(.*?)<!-- SASA-2 -->",raw,re.S)
        if not m: continue
        new,n=fix_sasa(m.group(1))
        if n:
            tot+=n; files+=1
            if len(samples)<25:
                for mm in re.finditer(r".{25}\S !",new):
                    samples.append(os.path.basename(p)+": "+mm.group(0).replace("\n"," ")); break
            if FIX:
                b=os.path.join(bk,os.path.basename(p))
                if not os.path.exists(b): shutil.copy2(p,b)
                open(p,"wb").write((raw[:m.start(1)]+new+raw[m.end(1):]).encode("utf-8"))
print("\n".join(samples))
print("spaces added: %d in %d files %s"%(tot,files,"(FIXED)" if FIX else "(dry run)"))
EOF
python excl_space.py
