# Cartea 9 - "Leadership pe intelesul tuturor": cuprins nou, design, legaturi interne, numere de pagina.
# Sursa: b9_orig.docx (copie necriptata a lui FINAL.docx). Rulare: python build9.py  (vezi fin9.py)
import docx,re,sys,copy,json,os
from docx.oxml import parse_xml
from docx.oxml.ns import qn
from xml.sax.saxutils import escape
from PIL import Image,ImageChops
W='xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"'
RN='http://schemas.openxmlformats.org/officeDocument/2006/relationships'
VS='{urn:schemas-microsoft-com:vml}'
RED,GREEN,GRAY='8B1A2B','4F6F62','404040'
K=1.3   # textul cartii are 16 pt (fata de ~12 pt la celelalte carti): titlurile se maresc proportional
SRC=os.path.join(os.path.dirname(os.path.abspath(__file__)),'b9_orig.docx')
COVER_PNG='E:/Carte/BB/++++carti scrise de bebe/GATA - 9 - Leadership - Pe intelesul tuturor - 1 Martie 2009/Coperta Leadership - 10 decembrie 2007 (Part 1) BUN.png'
C=dict(title='Leadership pe înțelesul tuturor',tl=['LEADERSHIP','pe înțelesul tuturor'],author='Neculai Fântânaru',year=2007,isbn='978-973-0-05386-9')
PARTLAB=['PARTEA ÎNTÂI','PARTEA A DOUA','PARTEA A TREIA','PARTEA A PATRA','PARTEA A CINCEA']
SPEC={'PREFAŢĂ':('Prefata','Prefață'),'PROLOG':('Prolog','Prolog'),'Cum să alegeţi un curs de leadership':('Curs','Cum să alegeți un curs de leadership'),'Despre autor':('Autor','Despre autor'),'Bibliografie':('Bibliografie','Bibliografie')}
FIXT={'Non-Liderul':'Non-liderul'}
def ro(s): return s.translate(str.maketrans('şţŞŢ','șțȘȚ'))
def T(e):
  s=''.join((a.text or '') if a.tag==qn('w:t') else ' ' if a.tag in(qn('w:tab'),qn('w:br')) and a.getparent().tag==qn('w:r') else '' for a in e.iter())
  return re.sub(r'\s+',' ',s).strip()
def Tn(e):  # text fara casete de text
  s=''.join((a.text or '') for a in e.iter(qn('w:t')) if not any(p.tag==qn('w:txbxContent') for p in a.iterancestors()))
  return re.sub(r'\s+',' ',s).strip()
def empty(e): return e.tag==qn('w:p') and not T(e) and not any(e.find('.//'+qn('w:'+t)) is not None for t in('pict','drawing','object','footnoteReference','sectPr','footnoteRef'))
def isline(e): return e.tag==qn('w:p') and not T(e) and e.find('.//'+VS+'line') is not None
def norm(s): return re.sub(r'\W','',s.casefold())
def run(t,sz,b=0,i=0,c=None,x=''):
  sz=round(sz*K)
  return f'<w:r><w:rPr>{"<w:b/><w:bCs/>" if b else ""}{"<w:i/><w:iCs/>" if i else ""}{"<w:smallCaps/>" if "caps" in x else ""}{f"<w:color w:val=%s/>"%chr(34).join(["",c,""]) if c else ""}{"<w:spacing w:val=%s40%s/>"%(chr(34),chr(34)) if "sp" in x else ""}<w:sz w:val="{sz}"/><w:szCs w:val="{sz}"/><w:lang w:val="ro-RO"/></w:rPr>'+('<w:tab/>' if t=='\t' else f'<w:t xml:space="preserve">{escape(t)}</w:t>')+'</w:r>'
def para(inner='',jc='center',bef=0,aft=0,ind='',kn=0,pb=0,lvl=None,line='',tabs='',bdr=''):
  return parse_xml(f'<w:p {W}><w:pPr>{"<w:keepNext/>" if kn else ""}{"<w:pageBreakBefore/>" if pb else ""}{bdr}{tabs}<w:spacing w:before="{bef}" w:after="{aft}"{line}/>{ind}<w:jc w:val="{jc}"/>{f"<w:outlineLvl w:val=%s%d%s/>"%(chr(34),lvl,chr(34)) if lvl is not None else ""}</w:pPr>{inner}</w:p>')
def link(a,inner): return f'<w:hyperlink w:anchor="{a}" w:history="1">{inner}</w:hyperlink>'
bid=[5000]
def bm(name,inner):
  bid[0]+=1; return f'<w:bookmarkStart w:id="{bid[0]}" w:name="{name}"/>{inner}<w:bookmarkEnd w:id="{bid[0]}"/>'
def rule(b=240,a=240,kn=0): return para(bef=b,aft=a,kn=kn,ind='<w:ind w:left="3700" w:right="3700"/>',bdr=f'<w:pBdr><w:bottom w:val="single" w:sz="6" w:space="1" w:color="{RED}"/></w:pBdr>')
def back(a,pb=1): return para(link(a,run('↑ Cuprins',18,i=1,c='9A9A9A')),jc='right',kn=1,pb=pb)
def cover():
  f='cover9.jpg'
  if os.path.exists(f): return f
  im=Image.open(COVER_PNG).convert('RGB').crop((0,1780,2750,4333)).rotate(90,expand=True)
  bb=ImageChops.difference(im,Image.new('RGB',im.size,'white')).convert('L').point(lambda v:255 if v>16 else 0).getbbox()
  c=im.crop(bb); w,h=c.size; S=max(w/.80/2,h/.82/3); P=Image.new('RGB',(round(S*2),round(S*3)),'white'); P.paste(c,((P.width-w)//2,(P.height-h)//2)); P.save(f,quality=94,dpi=(300,300)); return f
def build(gaps,pages,out):
  d=docx.Document(SRC); body=d.element.body; ch=list(body); final=ch[-1]; N=len(ch)
  defs={}
  for s in body.iter(VS+'shapetype'): defs.setdefault(s.get('id'),copy.deepcopy(s))
  heads=[]
  for i,e in enumerate(ch):
    t=T(e)
    if e.find('.//'+qn('w:txbxContent')) is not None: heads.append((i,'ch'))
    elif re.match(r'(Partea întâi|A (doua|treia|patra|cincea) parte)$',t): heads.append((i,'part'))
    elif t in SPEC: heads.append((i,'spec'))
    elif t.startswith('Vi se pare greu?'): heads.append((i,'solo'))
  starts=[h[0] for h in heads]+[N-1]
  # linia de inchidere a casetei de la final de capitol ramane cu ultimul rand al casetei (fara pagina cu linia singura)
  from docx.text.paragraph import Paragraph as _P
  closers=0
  for i,e in enumerate(ch):
    if not isline(e): continue
    j=i+1
    while j<N and empty(ch[j]): j+=1
    if j not in starts: continue
    k=i-1
    while k>0 and empty(ch[k]): _P(ch[k],None).paragraph_format.keep_with_next=True; k-=1
    if T(ch[k]): _P(ch[k],None).paragraph_format.keep_with_next=True; closers+=1
  def wipe_before(i):
    j=i-1
    while j>=0 and ch[j].getparent() is not None and empty(ch[j]): body.remove(ch[j]); j-=1
  toc=[];info=[];rep=[];first=True;num=0;npart=0
  for i,kind in heads:
    el=ch[i]
    if kind=='solo':
      wipe_before(i); p=docx.text.paragraph.Paragraph(el,None).paragraph_format; p.page_break_before=True; p.space_before=docx.shared.Pt(gaps.get('solo',90)); info.append(('solo',T(el))); continue
    if kind=='part':
      npart+=1; j=i+1; tt=[]
      assert isline(ch[j]); j+=1
      while not T(ch[j]): j+=1
      while T(ch[j]): tt.append(ro(T(ch[j]))); j+=1
      lab=PARTLAB[npart-1]; a,b=f'Partea_{npart}',f'Cuprins_P{npart}'; title=' '.join(tt)
      new=[back(b),para(bm(a,link(b,run(lab,40,b=1,c=RED,x='sp'))),bef=3000,kn=1,lvl=0),rule(160,400,1),para(link(b,run(title,72)),kn=1)]
      toc.append(dict(kind='part',num=lab,t=title,a=a,b=b,desc=''))
      wipe_before(i)
      for e in new: el.addprevious(e)
      for x in range(i,j): body.remove(ch[x])
      continue
    end=min(s for s in starts if s>i)
    if kind=='ch':
      num+=1; j=i; tx=[]
      while not isline(ch[j]):
        t=Tn(ch[j])
        if t: tx.append(t)
        j+=1
        assert j<end,(num,tx)
      title=ro(tx[-1]); title=FIXT.get(title,title); au=ro(tx[-2]); ep=ro(re.sub(r'\.\.+',' ',' '.join(tx[:-2])).strip())
      j+=1; nk=f'{num:02d}'
    else:
      title=SPEC[T(el)][1]; nk=SPEC[T(el)][0]; ep=None; j=i+1
    while empty(ch[j]) or (not ep and isline(ch[j])): j+=1
    q0=j; a,b='Capitol_'+nk,'Cuprins_'+nk
    new=[back(b,0 if first else 1)]
    if ep:
      new+=[para(bm(a,link(b,run(f'-{num}-',120))),kn=1,aft=60),para(link(b,run(title,40,b=1,c=RED)),kn=1,lvl=0),rule(0,240,1),
            para(run(ep,32,i=1,c='1F5C46'),jc='both',kn=1,ind='<w:ind w:left="400" w:right="400"/>'),para(run(au,30,c=GRAY),jc='right',bef=80,kn=1,ind='<w:ind w:right="400"/>')]
    else:
      new+=[para(bm(a,link(b,run(title,40,b=1,c=RED))),kn=1,bef=200,lvl=0),rule(0,0,1)]
    h=gaps.get(nk,60.0) if ep else 40.0
    new.append(para(kn=1,line=f' w:line="{round(h*20)}" w:lineRule="exact"'))
    wipe_before(i)
    for e in new: el.addprevious(e)
    for x in range(i,q0):
      if ch[x].getparent() is not None: body.remove(ch[x])
    desc=f'{ep} – '+au.replace(' ','\u00a0') if ep else ''
    toc.append(dict(kind='ch',num=num if ep else None,t=title,a=a,b=b,desc=desc))
    info.append((nk,next(T(x) for x in ch[q0:] if T(x))[:60])); first=False
  # subtitluri: tinute cu textul urmator
  from docx.text.paragraph import Paragraph
  L=[e for e in body if e.tag==qn('w:p')]; subfix=0
  def isb(p):
    tx=T(p)
    if not tx or len(tx)>=140 or p.find('.//'+qn('w:hyperlink')) is not None: return False
    rs=[r for r in p.iter(qn('w:r')) if ''.join(t.text or '' for t in r.findall(qn('w:t'))).strip()]
    return bool(rs) and p.find('.//'+qn('w:pict')) is None and all(r.find(qn('w:rPr')+'/'+qn('w:b')) is not None for r in rs)
  for n in range(len(L)-2):
    if L[n].find('.//'+qn('w:bookmarkStart')) is None and isb(L[n]) and T(L[n])!='Neculai Fântânaru':
      Paragraph(L[n],None).paragraph_format.keep_with_next=True
      m=n+1
      while m<len(L) and empty(L[m]): Paragraph(L[m],None).paragraph_format.keep_with_next=True; m+=1
      subfix+=1
  # numar de pagina in subsol
  sec=d.sections[-1]; sec.bottom_margin=docx.shared.Twips(1100); sec.footer_distance=docx.shared.Twips(440)
  fp=sec.footer.paragraphs[0]; fp.alignment=1
  for x in list(fp._p):
    if x.tag==qn('w:r'): fp._p.remove(x)
  for r in parse_xml(f'<w:p {W}>'+''.join(f'<w:r><w:rPr><w:color w:val="{GRAY}"/><w:sz w:val="26"/></w:rPr>{z}</w:r>' for z in('<w:fldChar w:fldCharType="begin"/>','<w:instrText xml:space="preserve"> PAGE </w:instrText>','<w:fldChar w:fldCharType="separate"/>','<w:t>1</w:t>','<w:fldChar w:fldCharType="end"/>'))+'</w:p>'): fp._p.append(r)
  ft=[r for r in final.findall(qn('w:footerReference')) if r.get(qn('w:type'))=='default'][0]; rid=ft.get(qn('r:id'))
  pn=final.find(qn('w:pgNumType'))
  if pn is not None: final.remove(pn)
  # coperta + pagini de inceput + cuprins
  img,_=d.part.get_or_add_image(cover())
  cov=parse_xml(f'''<w:p {W} xmlns:r="{RN}" xmlns:wp="http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing" xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" xmlns:pic="http://schemas.openxmlformats.org/drawingml/2006/picture"><w:pPr><w:spacing w:before="0" w:after="0"/><w:rPr><w:sz w:val="2"/></w:rPr><w:sectPr><w:pgSz w:w="10560" w:h="15840"/><w:pgMar w:top="1440" w:right="1440" w:bottom="1440" w:left="1440" w:header="720" w:footer="720" w:gutter="0"/><w:cols w:space="708"/></w:sectPr></w:pPr><w:r><w:rPr><w:noProof/><w:sz w:val="2"/></w:rPr><w:drawing><wp:anchor distT="0" distB="0" distL="0" distR="0" simplePos="0" relativeHeight="1" behindDoc="1" locked="0" layoutInCell="1" allowOverlap="1"><wp:simplePos x="0" y="0"/><wp:positionH relativeFrom="page"><wp:posOffset>0</wp:posOffset></wp:positionH><wp:positionV relativeFrom="page"><wp:posOffset>0</wp:posOffset></wp:positionV><wp:extent cx="6705600" cy="10058400"/><wp:effectExtent l="0" t="0" r="0" b="0"/><wp:wrapNone/><wp:docPr id="99001" name="Coperta" descr="Coperta cărții {escape(C['title'])}"/><wp:cNvGraphicFramePr/><a:graphic><a:graphicData uri="http://schemas.openxmlformats.org/drawingml/2006/picture"><pic:pic><pic:nvPicPr><pic:cNvPr id="99001" name="Coperta"/><pic:cNvPicPr/></pic:nvPicPr><pic:blipFill><a:blip r:embed="{img}"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill><pic:spPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="6705600" cy="10058400"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom></pic:spPr></pic:pic></a:graphicData></a:graphic></wp:anchor></w:drawing></w:r></w:p>''')
  A=C['author']; wide='<w:ind w:left="900" w:right="900"/>'
  legal='Nicio parte a acestei publicații nu poate fi reprodusă, stocată sau transferată în orice formă sau prin orice mijloace (electronice, mecanice sau prin fotocopiere) fără acordul prealabil și în scris al autorului sau al companiei Tip B SRL, fiind supusă prevederilor privind drepturile de autor.'
  fr=[cov,para(run(A,40),bef=600,aft=3000),para(run(C['tl'][0],88),aft=200),para(run(C['tl'][1],44,i=1),aft=120)]
  fr+=[para(run(C['title'],30,b=1,i=1,c=RED),pb=1,bef=2000,aft=80),para(run(A,24,x='caps')),rule(200,360),
   para(run(f'Copyright © {C["year"]}, Neculai-Ioan Fântânaru.',21),aft=20),para(run('Toate drepturile rezervate.',21),aft=160),
   para(run(legal,19,i=1,c='6B6B6B'),ind=wide),rule(),
   para(run('Descrierea CIP a Bibliotecii Naționale a României',20,b=1,x='caps'),aft=100),para(run('NECULAI IOAN FÂNTÂNARU',21),aft=20),para(run(C['title'],21,i=1),aft=20),para(run('Bibliogr.',21),aft=20),para(run('ISBN '+C['isbn'],21,b=1)),rule(),
   para(run('Redactare: ',20,c='6B6B6B',x='caps')+run('Neculai-Ioan Fântânaru',21),aft=40),para(run('Coperta: ',20,c='6B6B6B',x='caps')+run('Neculai-Ioan Fântânaru',21),aft=40),rule(),
   para(run('Printed in ROMANIA',20,b=1,c=RED,x='sp')),
   para(run('CUPRINS',48,b=1,c=RED,x='sp'),pb=1,aft=500,lvl=0)]
  def fld(a,c,sz):
    sz=round(sz*K); rp=f'<w:rPr><w:b/><w:bCs/><w:color w:val="{c}"/><w:sz w:val="{sz}"/><w:szCs w:val="{sz}"/></w:rPr>'
    return ''.join(f'<w:r>{rp}{z}</w:r>' for z in('<w:fldChar w:fldCharType="begin"/>',f'<w:instrText xml:space="preserve"> PAGEREF {a} \\h </w:instrText>','<w:fldChar w:fldCharType="separate"/>',f'<w:t>{pages.get(a,"0")}</w:t>','<w:fldChar w:fldCharType="end"/>'))
  RT=9180; tabs=f'<w:tabs><w:tab w:val="left" w:pos="720"/><w:tab w:val="right" w:leader="dot" w:pos="{RT}"/></w:tabs>'
  for n,t in enumerate(toc):
    if t['kind']=='part':
      fr.append(para(bm(t['b'],link(t['a'],run(t['num']+' – '+t['t'],26,b=1,c='1F5C46')+run('\t',26,c=GRAY)+fld(t['a'],GRAY,26))),jc='left',bef=480,aft=80,kn=1,tabs=f'<w:tabs><w:tab w:val="right" w:leader="dot" w:pos="{RT}"/></w:tabs>',ind='<w:ind w:right="720"/>')); continue
    nm=run(f"{t['num']}.",28,b=1,c=RED) if t['num'] else ''
    fr.append(para(bm(t['b'],link(t['a'],nm+run('\t',28,b=1,c=RED)+run(t['t'],28,b=1,c=RED)+run('\t',26,c=GRAY)+fld(t['a'],GRAY,26))),jc='left',bef=0 if n==0 else 220,aft=40,kn=1 if t['desc'] else 0,tabs=tabs,ind='<w:ind w:left="720" w:right="720" w:hanging="720"/>'))
    if t['desc']: fr.append(para(run(t['desc'],23,i=1,c=GREEN),jc='both',aft=60,ind='<w:ind w:left="720" w:right="900"/>'))
  sp=parse_xml(f'<w:sectPr {W} xmlns:r="{RN}"><w:footerReference w:type="default" r:id="{rid}"/><w:pgSz w:w="12240" w:h="15840"/><w:pgMar w:top="1440" w:right="1530" w:bottom="1100" w:left="1530" w:header="720" w:footer="440" w:gutter="0"/><w:cols w:space="720"/><w:titlePg/><w:docGrid w:linePitch="360"/></w:sectPr>')
  fr[-1].pPr.append(sp)
  for n,e in enumerate(fr): body.insert(n,e)
  seen=set(); fixed=0
  for s in list(body.iter()):
    if not isinstance(s.tag,str): continue
    if s.tag==VS+'shapetype': seen.add(s.get('id'))
    elif s.get('type','').startswith('#_x0000_t') and s.get('type')[1:] not in seen and s.get('type')[1:] in defs:
      s.addprevious(copy.deepcopy(defs[s.get('type')[1:]])); seen.add(s.get('type')[1:]); fixed+=1
  d.core_properties.title=C['title']; d.core_properties.author='Neculai I. Fântânaru'
  d.save(out); rep.append(('sub',subfix)); rep.append(('casete',closers)); return toc,info,rep,fixed
if __name__=='__main__':
  t,i,r,f=build({},{},'b9_t.docx'); print(len(t),r,'shapetypes',f)
  for x in t: print('  ',x['num'],'|',x['t'],'|',x['desc'][:150])
