import sys,json,win32com.client as w,fitz
from build import build
from cal import ren,score
k=sys.argv[1]; g,p,t=json.load(open(k+'.json')); a=w.DispatchEx('Word.Application'); a.DisplayAlerts=0
try:
  for i in range(3):
    build(k,g,p,k+'_n.docx'); q=ren(a,k+'_n.docx',k+'_n.pdf'); ok=all(p.get(x)==q[x] for x in q); p=q; json.dump([g,p,t],open(k+'.json','w')); print(k,i,ok)
    if ok: break
finally: a.Quit()
print({a:b for a,b in score(k+'_n.pdf',p).items() if b})
