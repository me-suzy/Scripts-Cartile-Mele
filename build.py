import docx,re,sys,copy,json,os,glob
from docx.oxml import parse_xml
from docx.oxml.ns import qn
from xml.sax.saxutils import escape
from PIL import Image,ImageChops
exec(open('dump.py',encoding='utf8').read().split('for k,f')[0])
W='xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"'
RN='http://schemas.openxmlformats.org/officeDocument/2006/relationships'
VS='{urn:schemas-microsoft-com:vml}'
RED,GREEN,GRAY='8B1A2B','4F6F62','404040'
CFG={
'b20':dict(pre='AM_',title='Atingerea maestrului',tl=['ATINGEREA','MAESTRULUI'],author='Neculai Ioan Fântânaru',year=2009,isbn='978-973-0-07320-1',cov='20',out='Atingerea maestrului',tip=0),
'b13':dict(pre='LP_',title='Leadership puzzle',tl=['LEADERSHIP','PUZZLE'],author='Neculai Ioan Fântânaru',year=2009,isbn='978-973-0-07008-8',cov='13',out='Leadership Puzzle',tip=0),
'b10':dict(pre='MG_',title='Leadership – Magia Măiestriei',tl=['LEADERSHIP','MAGIA MĂIESTRIEI'],author='Neculai Fântânaru',year=2008,isbn='978-973-0-05761-4',cov='10',out='Leadership - Magia maiestriei',tip=1),
'b11':dict(pre='PC_',title='Performanța în conducere',tl=['PERFORMANȚA','ÎN','CONDUCERE'],author='Neculai Fântânaru',year=2008,isbn='978-973-0-05987-8',cov='11',out='Performanta in conducere',tip=1)}
TOC10="""Porniți de unul singur la drum|Descoperiți-vă potențialul ascuns|Însușiți-vă mentalitatea eroului|Luați seama la inamicul ascuns|Nu uitați care vă sunt rădăcinile|Principiul simplității|Ce îi deosebește cu adevărat pe cutezători de ceilalți oameni|Factorii esențiali ai succesului în conducere|Asul din mânecă|Puterea nemărginită|Profesionalismul|Gândiți înainte de toate|Fiți mereu bine informat|Însușiți-vă o bucată de cozonac|Potențialul nelimitat al liderilor|Cu o echipă vă veți descurca mai bine|Câștigați respectul oamenilor|Clădiți un parteneriat puternic|Alegerea conducătorului|Efectele încrederii|Frica|Invidia|Lenea|Lăcomia|Supraevaluarea propriilor forțe""".split('|')
PARTS={'PARTEA ÎNTÂI':'Dezvoltați-vă un simț al misiunii','PARTEA A DOUA':'Secretul măiestriei','PARTEA A TREIA':'Magia măiestriei','PARTEA A PATRA':'Descoperiți munca în echipă','PARTEA A CINCEA':'Cele 5 puncte slabe ale liderului'}
SHIFT={'b11':{'Fiecare conducător de oști are':10,'Oamenii care îmbrățișează schimbarea':16,'Cine deține cunoașterea':36,'În orice competiție, nu cel':27}}
def T(e):
  s=''.join((a.text or '') if a.tag==qn('w:t') else ' ' if a.tag in(qn('w:tab'),qn('w:br')) and a.getparent().tag==qn('w:r') else '' for a in e.iter())
  return re.sub(r'\s+',' ',s).strip()
def empty(e): return e.tag==qn('w:p') and not T(e) and not any(e.find('.//'+qn('w:'+t)) is not None for t in('pict','drawing','object','footnoteReference','sectPr','footnoteRef'))
def norm(s): return re.sub(r'\W','',s.casefold())
def run(t,sz,b=0,i=0,c=None,x=''):
  return f'<w:r><w:rPr>{"<w:b/><w:bCs/>" if b else ""}{"<w:i/><w:iCs/>" if i else ""}{"<w:smallCaps/>" if "caps" in x else ""}{f"<w:color w:val=%s/>"%chr(34).join(["",c,""]) if c else ""}{"<w:spacing w:val=%s40%s/>"%(chr(34),chr(34)) if "sp" in x else ""}<w:sz w:val="{sz}"/><w:szCs w:val="{sz}"/><w:lang w:val="ro-RO"/></w:rPr>'+('<w:tab/>' if t=='\t' else f'<w:t xml:space="preserve">{escape(t)}</w:t>')+'</w:r>'
def para(inner='',jc='center',bef=0,aft=0,ppr='',ind='',kn=0,pb=0,lvl=None,line='',tabs='',bdr=''):
  return parse_xml(f'<w:p {W}><w:pPr>{"<w:keepNext/>" if kn else ""}{"<w:pageBreakBefore/>" if pb else ""}{bdr}{tabs}<w:spacing w:before="{bef}" w:after="{aft}"{line}/>{ind}<w:jc w:val="{jc}"/>{f"<w:outlineLvl w:val=%s%d%s/>"%(chr(34),lvl,chr(34)) if lvl is not None else ""}</w:pPr>{inner}</w:p>')
def link(a,inner): return f'<w:hyperlink w:anchor="{a}" w:history="1">{inner}</w:hyperlink>'
bid=[5000]
def bm(name,inner):
  bid[0]+=1; return f'<w:bookmarkStart w:id="{bid[0]}" w:name="{name}"/>{inner}<w:bookmarkEnd w:id="{bid[0]}"/>'
def rule(b=240,a=240,kn=0): return para(bef=b,aft=a,kn=kn,ind='<w:ind w:left="3900" w:right="3900"/>',bdr=f'<w:pBdr><w:bottom w:val="single" w:sz="4" w:space="1" w:color="{RED}"/></w:pBdr>')
def back(a,pb=1): return para(link(a,run('↑ Cuprins',18,i=1,c='9A9A9A')),jc='right',kn=1,pb=pb)
def cover(g):
  f=f'cover{g}.jpg'
  if os.path.exists(f): return f
  im=Image.open(f'front{g}.png').convert('RGB'); im=im.crop((0,0,1640,2553 if False else 2750))
  bb=ImageChops.difference(im,Image.new('RGB',im.size,'white')).convert('L').point(lambda v:255 if v>16 else 0).getbbox()
  c=im.crop(bb); w,h=c.size; S=max(w/.80/2,h/.82/3); P=Image.new('RGB',(round(S*2),round(S*3)),'white'); P.paste(c,((P.width-w)//2,(P.height-h)//2)); P.save(f,quality=94,dpi=(300,300)); return f
def build(k,gaps,pages,out):
  C=CFG[k]; d=docx.Document(F[k]); body=d.element.body; ch=list(body); final=ch[-1]; N=len(ch)
  heads=[]; parts=[]; solo=[]
  for i,e in enumerate(ch):
    b=[x.get(qn('w:name')) for x in e.iter(qn('w:bookmarkStart')) if x.get(qn('w:name')).startswith(C['pre'])]
    if b: heads.append((i,b[0]))
    elif k=='b11' and T(e)=='Mulțumiri': heads.append((i,'PC_Multumiri'))
    elif k=='b10' and T(e) in PARTS: parts.append(i)
  if k=='b11': solo=[158]
  if k=='b20': solo=[211]
  if k=='b10': solo=[2003]
  oldtoc={}
  if k in('b20','b13'):
    for e in ch[:heads[0][0]]:
      m=re.match(r'(?:(\d+)\. )?(.+?) / (\d*)$',T(e))
      if m: oldtoc[int(m[1]) if m[1] else m[2]]=m[2]
  defs={}
  for s in body.iter(VS+'shapetype'): defs.setdefault(s.get('id'),copy.deepcopy(s))
  toc=[];info=[];rep=[]
  def wipe_before(i):
    j=i-1
    while j>=0 and ch[j].getparent() is not None and empty(ch[j]): body.remove(ch[j]); j-=1
  starts=[h[0] for h in heads]+parts+[N-1]
  first=True
  for i,name in sorted(heads+[(p,'PART') for p in parts]):
    anchor_el=ch[i]
    if name=='PART':
      lab=T(ch[i]); j=i+1; tt=[]
      while ch[j].tag==qn('w:p') and j<i+10:
        if T(ch[j]): tt.append(T(ch[j]))
        j+=1
      nxt=min(s for s in starts if s>i); assert norm(''.join(tt))==norm(PARTS[lab]),(tt,)
      j=max(x for x in range(i,i+10) if T(ch[x]))
      n=len([p for p in toc if p['kind']=='part'])+1; a,b=f'Partea_{n}',f'Cuprins_P{n}'
      new=[back(b),para(bm(a,link(b,run(lab,40,b=1,c=RED,x='sp'))),bef=3000,kn=1,lvl=0),rule(160,400,1)]+[para(link(b,run(x,72)),kn=1) for x in tt]
      toc.append(dict(kind='part',num=lab,t=PARTS[lab],a=a,b=b,desc=''))
      wipe_before(i)
      for e in new: anchor_el.addprevious(e)
      for x in range(i,j+1): body.remove(ch[x])
      continue
    num=None; j=i
    m=re.search(r'_C(\d+)$',name)
    if m: num=int(m[1])
    if ch[i].tag==qn('w:tbl'):
      assert T(ch[i])==str(num); j=i+1
      while empty(ch[j]): j+=1
    tl=[]
    while T(ch[j]): 
      tl.append(T(ch[j])); j+=1
      if num is None: break
    q=j
    while empty(ch[q]): q+=1
    sh=[s for s in ch[q].iter() if isinstance(s.tag,str) and s.tag.startswith(VS) and s.get('type')=='#_x0000_t32' or s.tag==VS+'line']
    if sh and not T(ch[q]): assert len(sh)==1; j=q+1
    title=' '.join(tl); title=re.sub(r' -$','',title) if num else title
    # epigraph
    ep=[]
    if k in('b10','b11') and num:
      g=0
      while True:
        if empty(ch[j]): g+=1
        else:
          if g>=2 and ep: break
          g=0; ep.append(T(ch[j]))
        j+=1
      assert 2<=len(ep)<=3,(name,ep)
    while empty(ch[j]): j+=1
    q0=j
    nk=f'{num:02d}' if num else name.split('_')[1]
    a,b='Capitol_'+nk,'Cuprins_'+nk
    sz=40
    tp=para((link(b,run(title,sz,b=1,c=RED)) if num else bm(a,link(b,run(title,sz,b=1,c=RED)))),kn=1,bef=0 if num else 200,lvl=0)
    new=[back(b,0 if first else 1)]
    if num: new.append(para(bm(a,link(b,run(f'-{num}-',120 if ep else 144))),kn=1,aft=60 if ep else 200))
    new+=[tp,rule(0,240 if ep else 0,1)]
    if ep:
      qt=' '.join(ep[:-1]); new+=[para(run(qt,32,b=0,i=1,c='1F5C46'),jc='both',kn=1),para(run(ep[-1],30,c=GRAY),jc='right',bef=80,kn=1)]
    h=gaps.get(nk,60.0)
    new.append(para(kn=1,line=f' w:line="{round(h*20)}" w:lineRule="exact"'))
    wipe_before(i)
    for e in new: anchor_el.addprevious(e)
    for x in range(i,q0):
      if ch[x].getparent() is not None: body.remove(ch[x])
    # descriptor
    desc=''
    if ep: desc=f'{qt} – '+ep[-1].replace(' ','\u00a0')
    elif num:
      end=min(s for s in starts if s>i); subs=[];last=-9
      for x in range(q0,end):
        if ch[x].tag!=qn('w:p'): continue
        tx=T(ch[x]); rs=[r for r in ch[x].iter(qn('w:r')) if ''.join(t.text or '' for t in r.findall(qn('w:t'))).strip()]
        if tx and len(tx)<140 and rs and all(r.find(qn('w:rPr')+'/'+qn('w:b')) is not None for r in rs):
          if x==last+1: subs[-1]+=' '+tx
          else: subs.append(tx)
          last=x
      desc=' • '.join(subs)
    if num:
      t=oldtoc[num] if oldtoc else TOC10[num-1] if k=='b10' else title
    else: t={'PREFAȚĂ':'Prefață','PROLOG':'Prolog','EPILOG':'Epilog','CUVÂNT ÎNAINTE':'Cuvânt înainte'}.get(title,title)
    if norm(t)!=norm(title): rep.append(('TITLU DIFERIT',t,title))
    toc.append(dict(kind='ch',num=num,t=t,a=a,b=b,desc=desc))
    info.append((nk,T(ch[q0])[:60])); first=False
  for s in solo:
    wipe_before(s); p=ch[s]; pp=p.get_or_add_pPr(); x=pp.find(qn('w:pageBreakBefore'))
    p.paragraph_format if 0 else None
    from docx.text.paragraph import Paragraph
    f=Paragraph(p,None).paragraph_format; f.page_break_before=True; f.space_before=docx.shared.Pt(gaps.get('solo',110))
    info.append(('solo',T(p)[:60]))
  # subheadings: keep with following text, breathing space above
  from docx.text.paragraph import Paragraph
  subfix=0; L=[e for e in body if e.tag==qn('w:p')]
  def isb(p):
    tx=T(p)
    if not tx or len(tx)>=140 or p.find('.//'+qn('w:hyperlink')) is not None or p.find('.//'+qn('w:jc')) is not None and p.find('.//'+qn('w:jc')).get(qn('w:val'))=='center': return False
    rs=[r for r in p.iter(qn('w:r')) if ''.join(t.text or '' for t in r.findall(qn('w:t'))).strip()]
    return bool(rs) and p.find('.//'+qn('w:pict')) is None and all(r.find(qn('w:rPr')+'/'+qn('w:b')) is not None for r in rs)
  s0=[n for n,e in enumerate(L) if e.find('.//'+qn('w:bookmarkStart')) is not None][0]
  for n in range(s0,len(L)-2):
    if isb(L[n]) and T(L[n])!='Neculai Fântânaru':
      f=Paragraph(L[n],None).paragraph_format; f.keep_with_next=True
      if empty(L[n+1]): Paragraph(L[n+1],None).paragraph_format.keep_with_next=True
      pv=L[n-1]
      if T(pv) and not isb(pv) and L[n].getprevious() is pv: f.space_before=docx.shared.Pt(18); subfix+=1
  # front matter removal for b20/b13
  if k in('b20','b13'):
    for e in ch[:heads[0][0]]:
      if e.getparent() is not None: body.remove(e)
  # footer number
  ft=[r for r in final.findall(qn('w:footerReference')) if r.get(qn('w:type'))=='default'][0]; rid=ft.get(qn('r:id'))
  fp=d.part.related_parts[rid].element.findall(qn('w:p'))[0]
  for r in parse_xml(f'<w:p {W}>'+''.join(f'<w:r><w:rPr><w:color w:val="{GRAY}"/><w:sz w:val="22"/></w:rPr>{z}</w:r>' for z in('<w:fldChar w:fldCharType="begin"/>','<w:instrText xml:space="preserve"> PAGE </w:instrText>','<w:fldChar w:fldCharType="separate"/>','<w:t>1</w:t>','<w:fldChar w:fldCharType="end"/>'))+'</w:p>'): fp.append(r)
  pn=final.find(qn('w:pgNumType'))
  if pn is not None: final.remove(pn)
  # front
  img,_=d.part.get_or_add_image(cover(C['cov']))
  nf='<w:footnotePr><w:numFmt w:val="chicago"/></w:footnotePr>'
  cov=parse_xml(f'''<w:p {W} xmlns:r="{RN}" xmlns:wp="http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing" xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" xmlns:pic="http://schemas.openxmlformats.org/drawingml/2006/picture"><w:pPr><w:spacing w:before="0" w:after="0"/><w:rPr><w:sz w:val="2"/></w:rPr><w:sectPr>{nf}<w:pgSz w:w="10560" w:h="15840"/><w:pgMar w:top="1440" w:right="1440" w:bottom="1440" w:left="1440" w:header="720" w:footer="720" w:gutter="0"/><w:cols w:space="708"/></w:sectPr></w:pPr><w:r><w:rPr><w:noProof/><w:sz w:val="2"/></w:rPr><w:drawing><wp:anchor distT="0" distB="0" distL="0" distR="0" simplePos="0" relativeHeight="1" behindDoc="1" locked="0" layoutInCell="1" allowOverlap="1"><wp:simplePos x="0" y="0"/><wp:positionH relativeFrom="page"><wp:posOffset>0</wp:posOffset></wp:positionH><wp:positionV relativeFrom="page"><wp:posOffset>0</wp:posOffset></wp:positionV><wp:extent cx="6705600" cy="10058400"/><wp:effectExtent l="0" t="0" r="0" b="0"/><wp:wrapNone/><wp:docPr id="99001" name="Coperta" descr="Coperta cărții {escape(C['title'])}"/><wp:cNvGraphicFramePr/><a:graphic><a:graphicData uri="http://schemas.openxmlformats.org/drawingml/2006/picture"><pic:pic><pic:nvPicPr><pic:cNvPr id="99001" name="Coperta"/><pic:cNvPicPr/></pic:nvPicPr><pic:blipFill><a:blip r:embed="{img}"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill><pic:spPr><a:xfrm><a:off x="0" y="0"/><a:ext cx="6705600" cy="10058400"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom></pic:spPr></pic:pic></a:graphicData></a:graphic></wp:anchor></w:drawing></w:r></w:p>''')
  A=C['author']; wide='<w:ind w:left="1100" w:right="1100"/>'
  legal='Nicio parte a acestei publicații nu poate fi reprodusă, stocată sau transferată în orice formă sau prin orice mijloace (electronice, mecanice sau prin fotocopiere) fără acordul prealabil și în scris al autorului'+(' sau al companiei Tip B SRL' if C['tip'] else '')+', fiind supusă prevederilor privind drepturile de autor.'
  fr=[cov,para(run(A,40),bef=600,aft=3000)]+[para(run(x,88 if n==0 or k!='b10' else 52),aft=120) for n,x in enumerate(C['tl'])]
  fr+=[para(run(C['title'],30,b=1,i=1,c=RED),pb=1,bef=2600,aft=80),para(run(A,24,x='caps')),rule(200,360),
   para(run(f'Copyright © {C["year"]}, Neculai-Ioan Fântânaru.',21),aft=20),para(run('Toate drepturile rezervate.',21),aft=160),
   para(run(legal,19,i=1,c='6B6B6B'),ind=wide),rule(),
   para(run('Descrierea CIP a Bibliotecii Naționale a României',20,b=1,x='caps'),aft=100),para(run('NECULAI IOAN FÂNTÂNARU',21),aft=20),para(run(C['title'],21,i=1),aft=20),para(run('Bibliogr.',21),aft=20),para(run('ISBN '+C['isbn'],21,b=1)),rule(),
   para(run('Redactare: ',20,c='6B6B6B',x='caps')+run('Neculai-Ioan Fântânaru',21),aft=40),para(run('Coperta: ',20,c='6B6B6B',x='caps')+run('Neculai-Ioan Fântânaru',21),aft=40),rule(),
   para(run('Printed in ROMANIA',20,b=1,c=RED,x='sp')),
   para(run('CUPRINS',48,b=1,c=RED,x='sp'),pb=1,aft=500,lvl=0)]
  def fld(a,c,sz):
    rp=f'<w:rPr><w:b/><w:bCs/><w:color w:val="{c}"/><w:sz w:val="{sz}"/><w:szCs w:val="{sz}"/></w:rPr>'
    return ''.join(f'<w:r>{rp}{z}</w:r>' for z in('<w:fldChar w:fldCharType="begin"/>',f'<w:instrText xml:space="preserve"> PAGEREF {a} \\h </w:instrText>','<w:fldChar w:fldCharType="separate"/>',f'<w:t>{pages.get(a,"0")}</w:t>','<w:fldChar w:fldCharType="end"/>'))
  tabs='<w:tabs><w:tab w:val="left" w:pos="620"/><w:tab w:val="right" w:leader="dot" w:pos="9360"/></w:tabs>'
  for n,t in enumerate(toc):
    if t['kind']=='part':
      fr.append(para(bm(t['b'],link(t['a'],run(t['num']+' – '+t['t'],26,b=1,c='1F5C46')+run('\t',26,c=GRAY)+fld(t['a'],GRAY,26))),jc='left',bef=420,aft=60,kn=1,tabs='<w:tabs><w:tab w:val="right" w:leader="dot" w:pos="9360"/></w:tabs>',ind='<w:ind w:right="720"/>')); continue
    num=run(f"{t['num']}.",28,b=1,c=RED) if t['num'] else ''
    fr.append(para(bm(t['b'],link(t['a'],num+run('\t',28,b=1,c=RED)+run(t['t'],28,b=1,c=RED)+run('\t',26,c=GRAY)+fld(t['a'],GRAY,26))),jc='left',bef=0 if n==0 else 160 if k=='b20' else 220,aft=40,kn=1 if t['desc'] else 0,tabs=tabs,ind='<w:ind w:left="620" w:right="720" w:hanging="620"/>'))
    if t['desc']: fr.append(para(run(t['desc'],23,i=1,c=GREEN),jc='both',aft=60,ind='<w:ind w:left="620" w:right="900"/>'))
  sp=parse_xml(f'<w:sectPr {W} xmlns:r="{RN}"><w:footerReference w:type="default" r:id="{rid}"/>{nf}<w:pgSz w:w="12240" w:h="15840"/><w:pgMar w:top="1440" w:right="1440" w:bottom="1100" w:left="1440" w:header="720" w:footer="440" w:gutter="0"/><w:cols w:space="720"/><w:titlePg/><w:docGrid w:linePitch="360"/></w:sectPr>')
  fr[-1].pPr.append(sp)
  for n,e in enumerate(fr): body.insert(n,e)
  if k=='b10':
    n=0
    for r in list(body.iter(VS+'rect')):
      if r.get('id') in('_x0000_s1407','_x0000_s1654','_x0000_s1677','_x0000_s1678') or re.search(r'z-index:25207(2960|1936)',r.get('style') or ''):
        q=r.getparent(); assert len(q)==1 and not T(r); q.getparent().remove(q); n+=1
    assert n==6,n
  # nudge callouts that would fall below the page
  WP='{http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing}'
  for key,up in SHIFT.get(k,{}).items():
    hit=[p for p in body.iter(qn('w:p')) if p.getparent() is body and p.find('.//'+WP+'positionV') is not None and key in T(p)]
    assert len(hit)==1,(key,len(hit)); p=hit[0]; cnt=0
    for v in p.iter(WP+'positionV'):
      assert v.get('relativeFrom')=='paragraph'; o=v.find(WP+'posOffset'); o.text=str(int(o.text)-int(up*12700)); cnt+=1
    for s in p.iter():
      st=s.get('style') if isinstance(s.tag,str) and s.tag.startswith(VS) else None
      if st and 'position:absolute' in st and s.getparent().tag==qn('w:pict'):
        s.set('style',re.sub(r'margin-top:(-?[\d.]+)pt',lambda m:f'margin-top:{float(m[1])-up:g}pt',st)); cnt+=1
    print('deplasat',key,up,cnt)
  # shapetypes
  seen=set(); fixed=0
  for s in list(body.iter()):
    if not isinstance(s.tag,str): continue
    if s.tag==VS+'shapetype': seen.add(s.get('id'))
    elif s.get('type','').startswith('#_x0000_t') and s.get('type')[1:] not in seen and s.get('type')[1:] in defs:
      s.addprevious(copy.deepcopy(defs[s.get('type')[1:]])); seen.add(s.get('type')[1:]); fixed+=1
  d.core_properties.title=C['title']; d.core_properties.author='Neculai I. Fântânaru'
  d.save(out); rep.append(('sub',subfix)); return toc,info,rep,fixed
if __name__=='__main__':
  for k in CFG:
    t,i,r,f=build(k,{},{},k+'_t.docx'); print(k,len(t),r,'shapetypes',f); 
    for x in t: print('  ',x['num'],'|',x['t'],'|',x['desc'][:230],len(x['desc']))
