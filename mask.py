import fitz,sys
def mask(pdf):
  P=fitz.open(pdf); out=[]
  for n,p in enumerate(P):
    if n<3: continue
    W=p.get_text('words'); R=[]
    for d in p.get_drawings():
      r=d['rect']
      if d.get('fill') and min(d['fill'])>.98 and 10<r.width<60 and 10<r.height<60: R.append(r)
    for i,r in enumerate(R):
      h=[w[4] for w in W if min(w[2],r.x1)-max(w[0],r.x0)>1.5 and min(w[3],r.y1)-max(w[1],r.y0)>4]
      if h: out.append((n+1,[round(v) for v in r],h))
  return out
if __name__=='__main__':
  for f in sys.argv[1:]:
    m=mask(f); print(f,len(m)); [print('  ',x) for x in m]
