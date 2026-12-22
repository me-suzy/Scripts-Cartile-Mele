export PYTHONIOENCODING=utf8; B="/e/Carte/BB/++++carti scrise de bebe/GATA - 9 - Leadership - Pe intelesul tuturor - 1 Martie 2009"; ls -la "$B"; cd "$B"; python - <<'E'
import fitz,glob
for f in glob.glob('*.pdf'):
  d=fitz.open(f); print('==',f,len(d),d.metadata, d[0].rect)
  print('outline',d.get_toc()[:60])
  for i in range(min(14,len(d))):
    p=d[i]; L=p.get_links()
    print('--- p',i+1,'links',len(L),[ (l['kind'],l.get('page'),l.get('uri'),[round(x) for x in l['from']]) for l in L][:40])
    print(p.get_text()[:1500])
E
