# Verificare finala pentru cartea 9 (b9_n.docx / b9_n.pdf)
import re,json,collections,fitz,docx
from docx.oxml.ns import qn
from build9 import build,T,SRC
g,pages=json.load(open('b9.json')); toc,info,rep,fx=build(g,pages,'b9_chk.docx')
P=fitz.open('b9_n.pdf'); n0=pages['Capitol_Prefata']-1
tp=[p for p in range(3,n0) ]; bad=[]
tt=re.sub(r'\s+',' ',' '.join(P[p].get_text() for p in tp))
for t in toc:
  n=pages[t['a']]; x=re.sub(r'\W','',P[n-1].get_text()).casefold()
  if re.sub(r'\W','',t['t']).casefold() not in x: bad.append(('titlu lipsa pe pagina',n,t['t']))
  if t['kind']=='ch' and t['num'] and f"-{t['num']}-" not in P[n-1].get_text(): bad.append(('nr',n,t['num']))
  if not re.search(re.escape(t['num']+' – '+t['t'] if t['kind']=='part' else t['t'])+r'[ .…]*'+str(n)+r'\b',tt): bad.append(('cuprins',t['t'],n))
lk=[l for p in tp for l in P[p].get_links()]
ext=[l.get('uri') or l.get('file') for l in lk if l['kind'] not in(1,4)]
dest={l['page']+1 for l in lk if l['kind'] in(1,4)}; miss=[t['t'] for t in toc if pages[t['a']] not in dest]
backs=sum(1 for t in toc if any(tp[0]<=l.get('page',-1)<=tp[-1] for l in P[pages[t['a']]-1].get_links()))
foot=[p+1 for p in range(2,P.page_count) if str(p+1) not in [w[4] for w in P[p].get_text('words') if w[1]>740]]
blank=[p+1 for p in range(1,P.page_count) if len(P[p].get_text().strip())<6]
# subtitluri ramase singure jos in pagina
strand=[]
for p in range(n0,P.page_count):
  bl=[b for b in P[p].get_text('dict')['blocks'] if b['type']==0 and b['bbox'][3]<740]
  if not bl: continue
  ln=bl[-1]['lines'][-1]; sp=[s for s in ln['spans'] if s['text'].strip()]
  if sp and all(s['flags']&16 for s in sp) and len(''.join(s['text'] for s in sp))<70 and len(bl[-1]['lines'])==1: strand.append((p+1,''.join(s['text'] for s in sp)))
def ps(f): return [T(e) for e in docx.Document(f).element.body.iter(qn('w:p'))]
o=collections.Counter(x for x in ps(SRC) if x); n=collections.Counter(x for x in ps('b9_n.docx') if x)
lost=list((o-n).elements())
E=docx.Document(SRC).element.body; G=docx.Document('b9_n.docx').element.body
cnt=lambda b:{q:sum(1 for _ in b.iter(t)) for q,t in dict(draw=qn('w:drawing'),txbx=qn('w:txbxContent'),fn=qn('w:footnoteReference'),tbl=qn('w:tbl'),hyper_ext=qn('w:hyperlink')).items()}
bs=[b.get(qn('w:id')) for b in G.iter(qn('w:bookmarkStart'))]; be=[b.get(qn('w:id')) for b in G.iter(qn('w:bookmarkEnd'))]
print('pagini',P.page_count,'| intrari cuprins',len(toc),'| probleme',bad)
print('legaturi in cuprins',len(lk),'externe',ext,'| capitole fara legatura',miss,'| inapoi la cuprins',backs,'/',len(toc))
print('pagini fara numar',foot,'| pagini goale',blank,'| subtitluri singure jos',strand)
print('original',cnt(E),'\nnou     ',cnt(G),'\nbookmarkuri ok',sorted(bs)==sorted(be) and len(set(bs))==len(bs))
print('paragrafe disparute:',len(lost)); [print('   ',x[:90]) for x in lost]
