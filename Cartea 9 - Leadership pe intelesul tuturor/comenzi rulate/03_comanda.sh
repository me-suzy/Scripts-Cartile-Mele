export PYTHONIOENCODING=utf8; cd "/e/Carte/BB/++++carti scrise de bebe/GATA - 9 - Leadership - Pe intelesul tuturor - 1 Martie 2009"; md5sum *.pdf; python - <<'E'
import fitz,docx,zipfile,re
d=fitz.open('FINAL.pdf'); print(len(d))
for i in (3,4,5):
  for l in d[i].get_links(): print(i+1,l['kind'],l.get('uri') or l.get('file'),d[i].get_textbox(l['from']).strip()[:50])
for f in ('FINAL.docx','Vi se pare ca este greu.docx'):
  z=zipfile.ZipFile(f); x=z.read('word/document.xml').decode('utf8')
  D=docx.Document(f); s=D.sections
  print('==',f,len(x),'par',len(D.paragraphs),'sect',len(s),[(x.page_width,x.page_height,x.top_margin,x.left_margin) for x in s][:3])
  print('hyperlinks',x.count('<w:hyperlink'),'fld PAGEREF',x.count('PAGEREF'),'HYPERLINK fld',x.count('HYPERLINK'),'TOC',x.count(' TOC '),'bookmarks',x.count('<w:bookmarkStart'),'drawings',x.count('<w:drawing'),'pict',x.count('<w:pict'),'fn',x.count('footnoteReference'),'sectPr',x.count('<w:sectPr'))
  print(z.read('docProps/core.xml').decode()[-500:])
  for i,p in enumerate(D.paragraphs[:120]):
    t=p.text.strip()
    if t: print(i,p.style.name,'|',t[:90])
E
