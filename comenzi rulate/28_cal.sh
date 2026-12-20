export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; cat > cal.py <<'E'
import sys,fitz,json,os,win32com.client as w
from build import build,CFG
def score(pdf,pages):
  P=fitz.open(pdf); st=sorted((v,a) for a,v in pages.items()); out={}
  for n,(s,a) in enumerate(st):
    e=st[n+1][0] if n+1<len(st) else P.page_count+1; bad=[]
    for p in range(s,e):
      pg=P[p-1]; ims=[fitz.Rect(i['bbox']) for i in pg.get_image_info()]
      ls=[fitz.Rect(l['bbox']) for b in pg.get_text('dict')['blocks'] if b['type']==0 for l in b['lines'] if ''.join(x['text'] for x in l['spans']).strip()]
      for r in ims:
        if r.height<30: continue
        if r.y1>752: bad.append((p,'jos',round(r.y1-752)))
        for l in ls:
          if min(l.y1,r.y1)-max(l.y0,r.y0)>6 and min(l.x1,r.x1)-max(l.x0,r.x0)>5 and (l.x0<r.x0-3 or l.x1>r.x1+3): bad.append((p,'text',round(l.y0))); 
    out[a]=bad
  return out
def ren(a,src,pdf):
  d=a.Documents.Open(os.path.abspath(src),False,False,False); d.Repaginate()
  pg={b.Name:b.Range.Information(1) for b in d.Bookmarks if b.Name.startswith(('Capitol_','Partea_'))}
  d.ExportAsFixedFormat(os.path.abspath(pdf),17,False,0,0,1,1,0,True,True,1); d.Close(False); return pg
if __name__=='__main__':
  k,d=sys.argv[1],float(sys.argv[2])
  g,p,_=json.load(open(k+'.json')); g2={q:(v+d if q[0].isdigit() else v) for q,v in g.items()}
  if d:
    build(k,g2,p,f'{k}_o{d:g}.docx'); a=w.DispatchEx('Word.Application'); a.DisplayAlerts=0
    try: pg=ren(a,f'{k}_o{d:g}.docx',f'{k}_o{d:g}.pdf')
    finally: a.Quit()
    s=score(f'{k}_o{d:g}.pdf',pg)
  else: s=score(k+'_n.pdf',p)
  s={a:b for a,b in s.items()}; json.dump(s,open(f'{k}_o{d:g}.sc','w')); print(k,d,min(v for q,v in g2.items() if q[0].isdigit()),{a[-2:]:b for a,b in s.items() if b})
E
python cal.py b10 0; python cal.py b11 0
time (for d in -39 -19.5 19.5 39; do python cal.py b10 $d & done; wait)
time (for d in -39 -19.5 19.5 39; do python cal.py b11 $d & done; wait)
