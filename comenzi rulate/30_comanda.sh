export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; python - <<'E'
s=open('build.py',encoding='utf8').read()
s=s.replace("  # shapetypes\n","""  # nudge callouts that would fall below the page
  WP='{http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing}'
  for key,up in SHIFT.get(k,{}).items():
    hit=[p for p in body.iter(qn('w:p')) if p.getparent() is body and p.find('.//'+WP+'positionV') is not None and key in T(p)]
    assert len(hit)==1,(key,len(hit)); p=hit[0]; cnt=0
    for v in p.iter(WP+'positionV'):
      assert v.get('relativeFrom')=='paragraph'; o=v.find(WP+'posOffset'); o.text=str(int(o.text)-int(up*12700)); cnt+=1
    for s in p.iter():
      st=s.get('style') if isinstance(s.tag,str) and s.tag.startswith(VS) else None
      if st and 'position:absolute' in st and s.getparent().tag==qn('w:pict'):
        s.set('style',re.sub(r'margin-top:(-?[\\d.]+)pt',lambda m:f'margin-top:{float(m[1])-up:g}pt',st)); cnt+=1
    print('deplasat',key,up,cnt)
  # shapetypes
""",1)
s=s.replace("def T(e):","SHIFT={'b11':{'Fiecare conducător de oști are':10,'Oamenii care îmbrățișează schimbarea':16,'Cine deține cunoașterea':36,'În orice competiție, nu cel':27}}\ndef T(e):",1)
open('build.py','w',encoding='utf8').write(s)
import json
for k,d in(('b10',-39),('b11',-19.5)):
  g,p,t=json.load(open(k+'.json')); json.dump([{q:(v+d if q[0].isdigit() else v) for q,v in g.items()},p,t],open(k+'.json','w'))
f=open('fin2.py','w'); f.write('''import sys,json,win32com.client as w,fitz
from build import build
from cal import ren,score
k=sys.argv[1]; g,p,t=json.load(open(k+'.json')); a=w.DispatchEx('Word.Application'); a.DisplayAlerts=0
try:
  for i in range(3):
    build(k,g,p,k+'_n.docx'); q=ren(a,k+'_n.docx',k+'_n.pdf'); ok=all(p.get(x)==q[x] for x in q); p=q; json.dump([g,p,t],open(k+'.json','w')); print(k,i,ok)
    if ok: break
finally: a.Quit()
print({a:b for a,b in score(k+'_n.pdf',p).items() if b})
''')
E
(for k in b10 b11; do python fin2.py $k > $k.log 2>&1 & done; wait); cat b10.log b11.log
for k in b20 b10 b11 b13; do python check.py $k 2>&1 | grep ===== & done; wait
python - <<'E'
from sheet import sheet
import fitz
P=fitz.open('b11_n.pdf'); L=[i for i in range(6,P.page_count) if any(w in P[i].get_text() for w in('de oști','îmbrățișează','Cine deține','În orice competiție','improvizații'))]
print([i+1 for i in L]); sheet('b11_n.pdf',L[:10],'s11.png',5,60)
P=fitz.open('b10_n.pdf'); L=[i for i in range(6,P.page_count) if any(w in P[i].get_text() for w in('Diferența dintre\n','A fi un bun lider\n','Navigatorii fac','Performerii de vârf au\n','Expuneți-vă ideile\n','Puterea se află','sunt atât\n'))]
print([i+1 for i in L]); sheet('b10_n.pdf',L[:10],'s10.png',5,60)
E
