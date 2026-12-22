export PYTHONIOENCODING=utf8; S="$LOCALAPPDATA/Temp/claude/s/078300859419/scratchpad"; cd "$S/b9"; B="E:/Carte/BB/++++carti scrise de bebe/GATA - 9 - Leadership - Pe intelesul tuturor - 1 Martie 2009"; python - "$B" <<'E'
import docx,re,sys,fitz
from docx.oxml.ns import qn
from PIL import Image
D=docx.Document('b9_orig.docx'); body=D.element.body; ch=list(body)
def T(e): return re.sub(r'\s+',' ',''.join((a.text or '') for a in e.iter() if a.tag==qn('w:t'))).strip()
def tb(e): return [T(x) for x in e.iter(qn('w:txbxContent'))]
for i,e in enumerate(ch):
  t=T(e)
  if e.find('.//'+qn('w:txbxContent')) is not None:
    j=i+1; nx=[]
    while len(nx)<4 and j<len(ch):
      if T(ch[j]) or e.find('.//{urn:schemas-microsoft-com:vml}line') is not None: 
        if T(ch[j]): nx.append((j,T(ch[j])[:50]))
      j+=1
    print(i,'NR',tb(e)[0],'|',t[len(tb(e)[0])*2:][:60],'||',nx)
  elif re.match(r'(Partea|A \w+ parte)',t) and len(t)<40: print(i,'PART',t,'|',T(ch[i+3])[:50],T(ch[i+2])[:40])
  elif t and len(t)<60 and e.find('.//'+qn('w:b'))is not None and e.find('.//'+qn('w:jc')) is not None and e.find('.//'+qn('w:jc')).get(qn('w:val'))=='center' and t.upper()==t: pass
for i,e in enumerate(ch):
  t=T(e)
  if t in('PREFAŢĂ','PROLOG') or re.match(r'(Cum să alege|Despre autor|Bibliografie|Vi se pare greu)',t): print('SPEC',i,t[:60])
print('hyperlink',[ (T(h),h.get(qn('r:id'))) for h in body.iter(qn('w:hyperlink'))])
hd=D.sections[0].header._element; print(hd.xml[:200].count('x'), [x.get('{http://schemas.openxmlformats.org/officeDocument/2006/relationships}embed') for x in hd.iter('{http://schemas.openxmlformats.org/drawingml/2006/main}blip')])
im=Image.open(sys.argv[1]+'/Coperta Leadership - 10 decembrie 2007 (Part 1) BUN.png'); print('png',im.size,im.mode)
o=fitz.open('orig.pdf'); p=o[0]; print('p1',p.rect,p.get_images()[:2])
x=p.get_pixmap(dpi=60); x.save('p1.png'); im.convert('RGB').resize((im.width//6,im.height//6)).save('covpng.png')
E
