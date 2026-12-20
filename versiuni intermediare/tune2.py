import sys,os,re,json,statistics,fitz,win32com.client as w
from build import build,CFG
def lines(pdf):
  o=[]
  for n,p in enumerate(fitz.open(pdf)):
    L={}
    for x in p.get_text('words'): L.setdefault((x[5],x[6]),[]).append(x)
    for v in L.values(): o.append((n+1,v[0][3],re.sub(r'\W','',''.join(x[4] for x in v))))
  return o
def find(L,t,minp=1):
  t=re.sub(r'\W','',t)[:24]
  return [(p,y) for p,y,s in L if p>=minp and s and (s.startswith(t) or (len(s)>8 and t.startswith(s)))]
def render(a,k,src):
  d=a.Documents.Open(os.path.abspath(src),False,False,False); d.Repaginate()
  pg={b.Name:b.Range.Information(1) for b in d.Bookmarks if re.match('Capitol_|Partea_',b.Name)}
  d.ExportAsFixedFormat(os.path.abspath(k+'_n.pdf'),17,False,0,0,1,1,0,True,True,1); d.Close(False); return pg
k=sys.argv[1]; a=w.DispatchEx('Word.Application'); a.Visible=False; a.DisplayAlerts=0
try:
  O=lines(k+'_orig.pdf'); gaps,pages,_=json.load(open(k+'.json')); gaps={q:v for q,v in gaps.items() if v>14}
  start=int(sys.argv[2]) if len(sys.argv)>2 else 1
  for it in range(2):
    toc,info,rep,fx=build(k,gaps,pages,k+'_n.docx'); pg=render(a,k,k+'_n.docx'); L=lines(k+'_n.pdf')
    same=pg=={x:pages.get(x) for x in pg}; pages=pg
    ty={};ny={}
    for nk,t in info:
      m=(max(pages.values()) if 0 else 1)
      o=find(O,t); cp=pages.get('Capitol_'+nk)
      n=[z for z in find(L,t) if cp is None or z[0] in(cp,cp+1)]
      ty[nk]=o[0][1] if o else None; ny[nk]=n[0] if n else None
    mn={q:ny[q][1]-gaps.get(q,60.0) for q in ny if ny[q]}
    ok=lambda q: ty[q] and ty[q]<=420 and ty[q]>=mn.get(q,0)+14
    med=statistics.median([ty[q] for q in ty if q[0].isdigit() and ok(q)])
    big=0
    for nk,t in info:
      tg=ty[nk]
      if nk!='solo' and not ok(nk): tg=med
      if ny[nk] is None: print(k,'?',nk,t); continue
      if nk!='solo' and ny[nk][0]!=pages['Capitol_'+nk]: print(k,'alta pagina',nk)
      dlt=tg-ny[nk][1]; big=max(big,abs(dlt)); base=gaps.get(nk,110.0 if nk=='solo' else 60.0); v=base+dlt
      if v<14: print(k,'gap mic',nk,round(v,1)); v=14
      gaps[nk]=v
    print(k,'iter',it,'abatere max',round(big,2),'pagini stabile',same,'total',fitz.open(k+'_n.pdf').page_count,'med',round(med))
    json.dump([gaps,pages,ty],open(k+'.json','w'))
    if big<.3 and same: break
finally: a.Quit()
