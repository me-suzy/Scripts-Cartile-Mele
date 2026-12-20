export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; 
(for k in b20 b10 b11 b13; do python fin.py $k > $k.log 2>&1 & done; wait); grep -v Biblio b??.log
cat > check.py <<'E'
import sys,docx,re,fitz,json,collections,zipfile
from build import *
k=sys.argv[1]; toc,info,rep,fx=build(k,*json.load(open(k+'.json'))[:2],k+'_chk.docx')
P=fitz.open(k+'_n.pdf'); pages=json.load(open(k+'.json'))[1]; bad=[]
tp=[p for p in range(3,9) if any(l.get('kind')in(1,4) for l in P[p].get_links()) and 'Cuprins' not in P[p].get_text()[:12]]
# displayed numbers: compare ToC text numbers, footers, and where the heading actually is
tt=re.sub(r'\s+',' ',' '.join(P[p].get_text() for p in range(3,8)))
for t in toc:
  n=pages[t['a']]; x=re.sub(r'\W','',P[n-1].get_text()).casefold()
  if re.sub(r'\W','',t['t']).casefold() not in x: bad.append(('titlu lipsa pe pagina',n,t['t']))
  if t['num'] and t['kind']=='ch' and f"-{t['num']}-" not in P[n-1].get_text(): bad.append(('nr',n))
  if not re.search(re.escape(t['t'])+r'[ .]*'+str(n)+r'\b',tt): bad.append(('cuprins',t['t'],n))
# links
lk=[(p,l['page']) for p in range(3,8) for l in P[p].get_links() if l['kind'] in(1,4) and l.get('page',-1)>=0]
dest={b for a,b in lk if b>6 or b>3}; miss=[t['t'] for t in toc if pages[t['a']]-1 not in dest]
backs=sum(1 for t in toc if any(3<=l.get('page',-1)<=7 for l in P[pages[t['a']]-1].get_links()))
foot=[p+1 for p in range(2,P.page_count) if not re.search(rf'(^|\n){p+1}\s*$',P[p].get_text().rstrip()) and str(p+1) not in [w[4] for w in P[p].get_text('words') if w[1]>735]]
blank=[p+1 for p in range(P.page_count) if len(P[p].get_text().strip())<6 and p>0]
# body text unchanged (multiset of paragraphs)
def ps(f): return [T(e) for e in docx.Document(f).element.body.iter(qn('w:p'))]
o=collections.Counter(x for x in ps(F[k]) if x); n=collections.Counter(x for x in ps(k+'_n.docx') if x)
lost=[x for x in (o-n).elements() if not re.search(r' / \d+$',x)]
E=docx.Document(F[k]).element.body; G=docx.Document(k+'_n.docx').element.body
cnt=lambda b:{q:sum(1 for _ in b.iter(t)) for q,t in dict(draw=qn('w:drawing'),pict=qn('w:pict'),fn=qn('w:footnoteReference'),tbl=qn('w:tbl')).items()}
bs=[b.get(qn('w:id')) for b in G.iter(qn('w:bookmarkStart'))]; be=[b.get(qn('w:id')) for b in G.iter(qn('w:bookmarkEnd'))]
print('=====',k,'pagini',P.page_count,'probleme',bad,'| legaturi lipsa',miss,'| inapoi',backs,'/',len(toc),'| fara numar',foot,'| goale',blank,rep)
print(cnt(E),cnt(G),'bookmarkuri ok',sorted(bs)==sorted(be) and len(set(bs))==len(bs))
print('paragrafe disparute:',len(lost),[x[:70] for x in lost])
E
for k in b20 b10 b11 b13; do python check.py $k > $k.chk 2>&1 & done; wait; cat b??.chk
