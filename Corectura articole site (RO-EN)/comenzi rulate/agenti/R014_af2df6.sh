# 2026-12-03T02:02:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R014 && ls corrections/R014 2>/dev/null

# 2026-12-03T02:02:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R014 0 && python show.py R014 1

# 2026-12-03T02:02:20 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/R014"

# 2026-12-03T02:02:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R014 2 && python show.py R014 3

# 2026-12-03T02:03:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls && cat apply.py | head -150

# 2026-12-03T02:04:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R014 4 && python show.py R014 5

# 2026-12-03T02:05:16 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R014 6 && python show.py R014 7

# 2026-12-03T02:06:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R014 8 && python show.py R014 9

# 2026-12-03T02:07:02 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R014 10 && python show.py R014 11 && python show.py R014 12

# 2026-12-03T07:02:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show.py R014 13 > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/a13.txt; wc -c /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/a13.txt; grep -n "^--- EN" /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/a13.txt

# 2026-12-03T07:03:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -I "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/resolve.py" . R014 && grep -l "@@" corrections/R014/*.json; python apply.py R014

# 2026-12-03T07:03:40 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -I -c "
import json,glob
for f in ['thing-called-love-II','thing-called-love','things-have-changed-II','things-have-changed']:
    d=json.load(open('corrections/R014/'+f+'.html.json',encoding='utf-8'))
    for k,v in d.items():
        if '<em>' in v or k in('E1','E11'): print(f,k,len(v),repr(v[:25]),repr(v[-14:]))
"; python ro_fix.py --batch corrections/R014/ro_fixes.json

# 2026-12-03T07:03:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "BACKUP_EN\s*=\|^EN\s*=\|OUT\s*=" pair.py

# 2026-12-03T07:03:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls -la "/e/Carte/BB/17 - Site Leadership/backup_en_inainte_de_corectura/things-have-changed-II.html" && python -I - <<'EOF'
import json,re
p='corrections/R014/things-have-changed-II.html.json'
d=json.load(open(p,encoding='utf-8'))
# E1: drop everything after "settle in ... no answer. " and the wrong compromise quote
v=d['E1']
v=v.replace('"text_obisnuit">','\x00',1)  # protect
v=re.sub(r'All the little .*? compromises','All the little \\"it\'ll do\\" compromises'.replace('\\"','"'),v,1)
v=re.sub(r'no answer\. .*</p>$','no answer. @@Q:2@@</p>',v,flags=re.S)
d['E1']=v.replace('\x00','"text_obisnuit">')
v=d['E11']
d['E11']=re.sub(r'^<p class="text_obisnuit">.*? is a saying','<p class="text_obisnuit">@@Q:1@@ is a saying',v,flags=re.S)
json.dump(d,open(p,'w',encoding='utf-8'),ensure_ascii=False,indent=0)
print(d['E1'][:20], '...', d['E1'][-60:]); print(d['E11'][:60])
EOF

# 2026-12-03T07:04:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && S="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/resolve.py" && sed -i 's/qs = QRE.findall(orig)/qs = QRE.findall(re.sub(r"<[^>]*>", "", orig))/' "$S" && grep -n "qs =" "$S" && python -I "$S" . R014 && python -I - <<'EOF'
import json,os,sys
sys.path.insert(0,'.')
from pair import EN, sasa, paras, h
it=[i for i in json.load(open('batches/R014.json',encoding='utf-8')) if i['en']=='things-have-changed-II.html'][0]
t=open(r'E:\Carte\BB\17 - Site Leadership\backup_en_inainte_de_corectura\things-have-changed-II.html','rb').read().decode('utf-8')
cur=paras(sasa(t).replace('\r\n','\n'))
print('backup matches batch:', all(h(cur[i])==it['en_hash'][i] for i in range(len(it['en_hash']))))
d=json.load(open('corrections/R014/things-have-changed-II.html.json',encoding='utf-8'))
print(d['E1'][-25:], '|', d['E11'][25:40])
EOF

# 2026-12-03T07:04:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cp "/e/Carte/BB/17 - Site Leadership/backup_en_inainte_de_corectura/things-have-changed-II.html" "$(python -I -c "import sys;sys.path.insert(0,'.');from pair import EN;print(EN)")/things-have-changed-II.html" && python apply.py R014 | grep -v "already changed" ; python -I -c "
import json;d=json.load(open('corrections/R014/things-have-changed-II.html.json',encoding='utf-8'));print(d['E1'][200:330])"
