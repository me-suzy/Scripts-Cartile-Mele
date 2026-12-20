# 2026-12-04T00:35:07 | Show context of unverified names
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && PYTHONIOENCODING=utf-8 python -c "
import re,glob
for k in ['Romoșan','Episuoy','Mike Hassel']:
  for f in glob.glob('*.html'):
    t=open(f,encoding='utf-8',errors='replace').read();i=t.find(k)
    if i>=0: print(f,'::',re.sub('<[^>]+>','',t[i-300:i+150]).strip());print('--')"
