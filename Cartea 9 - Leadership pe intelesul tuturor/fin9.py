# Construieste cartea 9, o pagineaza in Word, aliniaza inceputul textului pe paginile de capitol,
# scrie in cuprins paginile reale si exporta PDF.  Rulare: python fin9.py   -> b9_n.docx, b9_n.pdf, b9.json
import os,re,json,sys,fitz,win32com.client as w
from build9 import build
def lines(pdf):
  o=[]
  for n,p in enumerate(fitz.open(pdf)):
    L={}
    for x in p.get_text('words'): L.setdefault((x[5],x[6]),[]).append(x)
    for v in L.values(): o.append((n+1,v[0][3],re.sub(r'\W','',''.join(x[4] for x in v))))
  return o
def find(L,t,pg):
  t=re.sub(r'\W','',t)[:24]
  a=[(p,y) for p,y,s in L if p in pg and s and s.startswith(t)]
  return a or [(p,y) for p,y,s in L if p in pg and len(s)>8 and t.startswith(s)]
def ren(a,src,pdf):
  d=a.Documents.Open(os.path.abspath(src),False,False,False); d.Repaginate()
  pg={b.Name:b.Range.Information(1) for b in d.Bookmarks if b.Name.startswith(('Capitol_','Partea_'))}
  d.ExportAsFixedFormat(os.path.abspath(pdf),17,False,0,0,1,1,0,True,True,1); d.Close(False); return pg
if __name__=='__main__':
  J='b9.json'; gaps,pages=json.load(open(J)) if os.path.exists(J) else ({},{})
  a=w.DispatchEx('Word.Application'); a.Visible=False; a.DisplayAlerts=0
  try:
    for it in range(6):
      toc,info,rep,fx=build(gaps,pages,'b9_n.docx'); pg=ren(a,'b9_n.docx','b9_n.pdf'); L=lines('b9_n.pdf')
      same=pg==pages; pages=pg; ys={}
      for nk,t in info:
        cp=pages.get('Capitol_'+nk) if nk!='solo' else None
        f=find(L,t,[cp] if cp else range(1,40))
        if not f: print('?',nk,t); continue
        ys[nk]=f[0][1]
      num=[ys[k] for k in ys if k[0].isdigit()]; oth=[ys[k] for k in ys if not k[0].isdigit() and k!='solo']
      G=lambda k:gaps.get(k,60.0)
      U=max(ys[k]-G(k)+14 for k in ys if k[0].isdigit()); V=0; big=0
      for nk,y in ys.items():
        if not nk[0].isdigit(): continue
        dl=(U if nk[0].isdigit() else V)-y; big=max(big,abs(dl)); gaps[nk]=max(14,gaps.get(nk,60.0)+dl)
      print('iter',it,'abatere max',round(big,2),'pagini stabile',same,'pagini',fitz.open('b9_n.pdf').page_count,'tinta',round(U,1),round(V,1),flush=True)
      json.dump([gaps,pages],open(J,'w'),indent=0)
      if big<.3 and same: break
  finally: a.Quit()
