export PYTHONIOENCODING=utf8; cd "$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; cat > pdf.py <<'E'
import sys,os,shutil,win32com.client as w
def topdf(pairs):
  a=w.DispatchEx('Word.Application'); a.Visible=False; a.DisplayAlerts=0
  try:
    for s,o in pairs:
      d=a.Documents.Open(os.path.abspath(s),False,True,False); d.ExportAsFixedFormat(os.path.abspath(o),17); print(s,d.ComputeStatistics(2)); d.Close(False)
  finally: a.Quit()
if __name__=='__main__':
  exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
  P=[]
  for k in ('b20','b10','b11','b13'): shutil.copy(F[k],k+'_orig.docx'); P.append((k+'_orig.docx',k+'_orig.pdf'))
  for k in ('b10','b11'):
    shutil.copy(os.path.dirname(F[k])+'/Cuprins.doc',k+'_cup.doc'); P.append((k+'_cup.doc',k+'_cup.pdf'))
  topdf(P)
E
python pdf.py
cat > sheet.py <<'E'
import fitz,sys
from PIL import Image
def sheet(pdf,pages,out,cols=6,dpi=50):
  p=fitz.open(pdf);ims=[]
  for i in pages:
    if i<p.page_count:
      x=p[i].get_pixmap(dpi=dpi);ims.append(Image.frombytes('RGB',(x.width,x.height),x.samples))
  w=max(i.width for i in ims)+6;h=max(i.height for i in ims)+6
  s=Image.new('RGB',(w*cols,h*((len(ims)-1)//cols+1)),'gray')
  for n,i in enumerate(ims): s.paste(i,(n%cols*w,n//cols*h))
  s.save(out)
if __name__=='__main__': sheet(sys.argv[1],eval(sys.argv[2]),sys.argv[3],int(sys.argv[4]),int(sys.argv[5]))
E
for k in b20 b10 b11 b13; do python sheet.py ${k}_orig.pdf "range(0,18)" ${k}_o.png 6 45; done
python -c "
import fitz
for k in ('b10','b11'):
  print('#####',k)
  for p in fitz.open(k+'_cup.pdf'): print(p.get_text()); print('---')
"
