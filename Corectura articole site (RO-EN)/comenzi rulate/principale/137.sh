# 2026-12-04T00:35:48 | Dry-run length-based paragraph alignment for tag fixes
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > tagalign.py <<'EOF'
"""Align EN<->RO paragraphs (unequal counts) by text-length DP, then set EN class = RO class for matched text_obisnuit* pairs.
python tagalign.py [--fix]"""
import os,re,json,sys,math,shutil
from pair import EN,RO,read,sasa,paras,BACKUP_EN,OUT
sys.stdout.reconfigure(encoding="utf-8")
FIX="--fix" in sys.argv
SKIP={"the-book-of-sand.html","the-book-of-books.html","contact.html","events.html","privacy-policy.html","terms-and-conditions.html","feedback_thankyou.html","partners.html"}
def ptag(p): return re.match(r"<p\b[^>]*>",p).group(0)
def cls(p):
    m=re.search(r'class="([^"]*)"',ptag(p)); return m.group(1) if m else ""
def ln(p): return max(1,len(re.sub(r"<[^>]+>|\s+","",p)))
def align(rp,ep):
    n,m=len(rp),len(ep); G=2.5; INF=1e18
    D=[[INF]*(m+1) for _ in range(n+1)]; B=[[None]*(m+1) for _ in range(n+1)]; D[0][0]=0
    for i in range(n+1):
        for j in range(m+1):
            if D[i][j]>=INF: continue
            if i<n and j<m:
                c=D[i][j]+abs(math.log(ln(ep[j])/ln(rp[i])))+(0 if cls(rp[i])==cls(ep[j]) else 0.3)
                if c<D[i+1][j+1]: D[i+1][j+1]=c; B[i+1][j+1]=(i,j,1)
            if i<n and D[i][j]+G<D[i+1][j]: D[i+1][j]=D[i][j]+G; B[i+1][j]=(i,j,0)
            if j<m and D[i][j]+G<D[i][j+1]: D[i][j+1]=D[i][j]+G; B[i][j+1]=(i,j,0)
    pairs=[]; i,j=n,m
    while (i,j)!=(0,0):
        pi,pj,mt=B[i][j]
        if mt: pairs.append((pi,pj))
        i,j=pi,pj
    return pairs[::-1]
diffs=json.load(open("tag_unequal_diffs.json",encoding="utf-8"))
tot=0
for en,v in diffs.items():
    if en in SKIP: continue
    ro=v[0]; epath=os.path.join(EN,en)
    raw=open(epath,"rb").read().decode("utf-8",errors="replace"); s_raw=sasa(raw); s=s_raw.replace("\r\n","\n")
    ep=paras(s); rp=paras(sasa(read(os.path.join(RO,ro))))
    new_s=s; ch=[]
    for i,j in align(rp,ep):
        r,e=rp[i],ep[j]
        if cls(r)!=cls(e) and "text_obisnuit" in cls(r) and "text_obisnuit" in cls(e):
            ratio=ln(e)/ln(r)
            ch.append("R%d->E%d %s->%s ratio=%.2f | %s"%(i,j,cls(e),cls(r),ratio,re.sub(r"<[^>]+>","",e)[:60]))
            if new_s.count(e)==1: new_s=new_s.replace(e,ptag(r)+e[len(ptag(e)):],1)
    if ch:
        tot+=len(ch); print("==",en,len(rp),len(ep)); print("\n".join(ch))
        if FIX and new_s!=s:
            b=os.path.join(BACKUP_EN,en)
            if not os.path.exists(b): shutil.copy2(epath,b)
            if "\r\n" in s_raw: new_s=new_s.replace("\n","\r\n")
            open(epath,"wb").write(raw.replace(s_raw,new_s,1).encode("utf-8"))
print("total",tot,"(FIXED)" if FIX else "(dry)")
EOF
python tagalign.py
