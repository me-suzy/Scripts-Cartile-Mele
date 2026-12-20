# 2026-12-04T00:28:27 | Check context of a meaning-changing fix
cd "/e/Carte/BB/17 - Site Leadership/Principal/ro" && PYTHONIOENCODING=utf-8 python -c "
import re
t=open('harta-leadershipului.html',encoding='utf-8').read();i=t.find('neînsoțit');print(re.sub('<[^>]+>','',t[i-500:i+400]))"
