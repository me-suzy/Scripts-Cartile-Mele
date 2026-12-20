# 2026-12-03T12:02:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O016

# 2026-12-03T12:02:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do echo "=== $i"; python show_ro.py O016 $i; done

# 2026-12-03T12:02:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do echo "=== $i"; python show_ro.py O016 $i; done

# 2026-12-03T12:02:57 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10 11; do echo "=== $i"; python show_ro.py O016 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt; for i in 12 13 14 15 16 ; do echo "=== $i"; python show_ro.py O016 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt; for i in 17 18 19 20 ; do echo "=== $i"; python show_ro.py O016 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/d.txt

# 2026-12-03T12:04:01 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O016 && cat > corrections/O016/ro_fixes.json <<'EOF'
[
{"ro":"credeti-ca-va-iubesc-si-ca-puteti-avea-incredere-in-mine.html","old":"la diverse lucruri par a se fi","new":"la diverse lucruri care par a se fi"},
{"ro":"credeti-ca-va-iubesc-si-ca-puteti-avea-incredere-in-mine.html","old":"stări de sprit","new":"stări de spirit"},
{"ro":"credeti-ca-va-iubesc-si-ca-puteti-avea-incredere-in-mine.html","old":"dincolo de ceea de a fost rostit","new":"dincolo de ceea ce a fost rostit"},
{"ro":"credeti-ca-va-iubesc-si-ca-puteti-avea-incredere-in-mine.html","old":"între simțire și viața,","new":"între simțire și viață,"},
{"ro":"doriti-sa-aveti-influenta.html","old":"biblioteca scolii","new":"biblioteca școlii"},
{"ro":"doriti-sa-aveti-influenta.html","old":"cărțile de botanica care","new":"cărțile de botanică care"},
{"ro":"doriti-sa-aveti-influenta.html","old":"introsprecția","new":"introspecția"},
{"ro":"doriti-sa-aveti-influenta.html","old":"în condițiile de confidențiale","new":"în condițiile confidențiale"},
{"ro":"doriti-sa-aveti-influenta.html","old":"se schimbă definitiv o dată cu","new":"se schimbă definitiv odată cu"},
{"ro":"doriti-sa-aveti-influenta.html","old":"pe motiv ca doar","new":"pe motiv că doar"},
{"ro":"doriti-sa-aveti-influenta.html","old":"datorita influenței","new":"datorită influenței"},
{"ro":"dominarea-spiritelor-la-egipteni-ritualul-de-magie-pentru-a-face-rau-cuiva.html","old":"te impiedică","new":"te împiedică"},
{"ro":"dominarea-spiritelor-la-egipteni-ritualul-de-magie-pentru-a-face-rau-cuiva.html","old":"pentru ca persoană să simtă","new":"pentru ca persoana să simtă"},
{"ro":"dominarea-spiritelor-la-egipteni-ritualul-de-magie-pentru-a-face-rau-cuiva.html","old":"vreau ca persoană să fie","new":"vreau ca persoana să fie"},
{"ro":"dominarea-spiritelor-la-egipteni-ritualul-de-magie-pentru-a-face-rau-cuiva.html","old":"mi se pare cum simpluță","new":"mi se pare cam simpluță"},
{"ro":"dominarea-spiritelor-la-egipteni-ritualul-de-magie-pentru-a-face-rau-cuiva.html","old":"Keops si conjuratia Ibisului","new":"Keops și conjurația Ibisului"},
{"ro":"domino-insights-II.html","old":"se degana dintr-un","new":"se degaja dintr-un"},
{"ro":"domino-insights-II.html","old":"câștigădu-și","new":"câștigându-și"},
{"ro":"domino-insights-II.html","old":"unei gândiri plină de aparențe","new":"unei gândiri pline de aparențe"},
{"ro":"domino-insights-II.html","old":"în sensului idealului","new":"în sensul idealului"},
{"ro":"domino-insights-II.html","old":"în a inspiră o senzație","new":"în a inspira o senzație"},
{"ro":"domino-insights-II.html","old":"</em> a liderului","new":"</em> al liderului"},
{"ro":"domino-insights.html","old":"razele pale a soarelui","new":"razele pale ale soarelui"},
{"ro":"domino-insights.html","old":"unei \"imaginii în oglindă\"","new":"unei \"imagini în oglindă\""},
{"ro":"domino-insights.html","old":"de abordare a creație,","new":"de abordare a creației,"},
{"ro":"domitor-bestiarum.html","old":"așteptând. Vezi gazelele","new":"așteptând. \"Vezi gazelele"},
{"ro":"domitor-bestiarum.html","old":"discreția ta sa devină","new":"discreția ta să devină"},
{"ro":"don-t-stop-me-now-II.html","old":"să instalez premizele","new":"să instalez premisele"},
{"ro":"don-t-stop-me-now-II.html","old":"în leadership premizele","new":"în leadership premisele"},
{"ro":"don-t-stop-me-now-II.html","old":"celor trăite prin reflectie","new":"celor trăite prin reflecție"},
{"ro":"don-t-stop-me-now-II.html","old":"parametriilor","new":"parametrilor"},
{"ro":"don-t-stop-me-now-II.html","old":"erau urmatoarele: constatarea unei realitati","new":"erau următoarele: constatarea unei realități"},
{"ro":"don-t-stop-me-now-II.html","old":"floating around în ecstasy","new":"floating around in ecstasy"},
{"ro":"don-t-stop-me-now-II.html","old":"într-un ansamblul de fenomene","new":"într-un ansamblu de fenomene"},
{"ro":"don-t-stop-me-now.html","old":"calculul matricii","new":"calculul matricei"},
{"ro":"don-t-stop-me-now.html","old":"Rene Descartes","new":"René Descartes"},
{"ro":"don-t-stop-me-now.html","old":"Ori tocmai aici","new":"Or tocmai aici"},
{"ro":"don-t-stop-me-now.html","old":"unei forme de gândire superioare de gândire","new":"unei forme de gândire superioare"},
{"ro":"don-t-stop-me-now.html","old":"Puțini cuteză","new":"Puțini cutează"},
{"ro":"don-t-stop-me-now.html","old":"cunoaștere pe îl creezi","new":"cunoaștere pe care îl creezi"},
{"ro":"don-t-stop-me-now.html","old":"cutenzanța","new":"cutezanța"},
{"ro":"dont-stop-the-dance.html","old":"fără a-și dea seama","new":"fără a-și da seama"},
{"ro":"dont-stop-the-dance.html","old":"ei îi scăpă din vedere","new":"ei îi scapă din vedere"},
{"ro":"dont-stop-the-dance.html","old":"stilul de pictură a unui artist","new":"stilul de pictură al unui artist"},
{"ro":"dont-stop-the-dance.html","old":"ale cărui pleoape","new":"ale căror pleoape"},
{"ro":"dont-stop-the-dance.html","old":"egoismului ei exagerbat","new":"egoismului ei exacerbat"},
{"ro":"dont-stop-the-dance.html","old":"închipuirea femeii plină de","new":"închipuirea femeii pline de"},
{"ro":"dont-stop-the-dance.html","old":"unei măști plină de umbre","new":"unei măști pline de umbre"},
{"ro":"dont-think-twice-its-all-right.html","old":"le-ar însera","new":"le-ar insera"},
{"ro":"dont-think-twice-its-all-right.html","old":"minuțiosul simt de evaluare","new":"minuțiosul simț de evaluare"},
{"ro":"dont-think-twice-its-all-right.html","old":"tendințele de te refugia","new":"tendințele de a te refugia"},
{"ro":"nu-incerca-sa-fugi-de-tine.html","old":"acelui suflu inspirație","new":"acelui suflu de inspirație"},
{"ro":"nu-incerca-sa-fugi-de-tine.html","old":"narațiuni unilaterale pierdută","new":"narațiuni unilaterale pierdute"},
{"ro":"nu-incerca-sa-fugi-de-tine.html","old":"este îndemnul îl aud","new":"este îndemnul pe care îl aud"},
{"ro":"nu-incerca-sa-fugi-de-tine.html","old":"ca piesa dominantă","new":"ca piesă dominantă"},
{"ro":"viseaza-si-priveste.html","old":"nemurire..și nu duci","new":"nemurire... și nu duci"},
{"ro":"viseaza-si-priveste.html","old":"în biblie nu scrie","new":"în Biblie nu scrie"},
{"ro":"viseaza-si-priveste.html","old":"munții din lor","new":"munții din loc"},
{"ro":"viseaza-si-priveste.html","old":"despre viața în funcție","new":"despre viață în funcție"},
{"ro":"viseaza-si-priveste.html","old":"dragostea interesul față de știință și plăcerea a învăța","new":"dragostea, interesul față de știință și plăcerea de a învăța"},
{"ro":"viseaza-si-priveste.html","old":"Plus ca întreținerea","new":"Plus că întreținerea"},
{"ro":"viseaza-si-priveste.html","old":"Ideea pe care eu expun","new":"Ideea pe care o expun"},
{"ro":"viseaza-si-priveste.html","old":"creației.În natură","new":"creației. În natură"},
{"ro":"visele.html","old":"elaborare continua să-ți","new":"elaborare continuă să-ți"},
{"ro":"visele.html","old":"trebuie deschizi ochii","new":"trebuie să deschizi ochii"},
{"ro":"visele.html","old":"care pot atrag atenția","new":"care pot atrage atenția"},
{"ro":"propulsati-va-in-directia-succesului.html","old":"Versiunea ta de trăi","new":"Versiunea ta de a trăi"},
{"ro":"propulsati-va-in-directia-succesului.html","old":"noua lui sarcina","new":"noua lui sarcină"},
{"ro":"propulsati-va-in-directia-succesului.html","old":"noua sarcina care","new":"noua sarcină care"},
{"ro":"propulsati-va-in-directia-succesului.html","old":"acea persoană pe care dorești să fii","new":"acea persoană care dorești să fii"},
{"ro":"dualitatea-este-rar-vazuta-cu-ochiul-liber.html","old":"Am mereu admirat","new":"Am admirat mereu"},
{"ro":"dualitatea-este-rar-vazuta-cu-ochiul-liber.html","old":"arată uluitoare condiție","new":"arată uluitoarea condiție"},
{"ro":"dualitatea-este-rar-vazuta-cu-ochiul-liber.html","old":"înspumate crează","new":"înspumate creează"},
{"ro":"fiecare-trandafir-a-fost-odata-un-boboc.html","old":"ecranizare dupa romanul","new":"ecranizare după romanul"},
{"ro":"fiecare-trandafir-a-fost-odata-un-boboc.html","old":"cheamă de la întuneric lumină","new":"cheamă de la întuneric la lumină"},
{"ro":"cutremur-in-topul-performantelor.html","old":"de Brazilianul Fabio","new":"de brazilianul Fabio"},
{"ro":"cutremur-in-topul-performantelor.html","old":"unei acțiuni concepută în acord","new":"unei acțiuni concepute în acord"},
{"ro":"cutremur-in-topul-performantelor.html","old":"se comporta natural","new":"se comportă natural"},
{"ro":"cutremur-in-topul-performantelor.html","old":"unității vitale ale unei echipe","new":"unității vitale a unei echipe"},
{"ro":"cutremur-in-topul-performantelor.html","old":"mediul de recunoștința din","new":"mediul de recunoștință din"},
{"ro":"cutremur-in-topul-performantelor.html","old":"în nici un fel","new":"în niciun fel"},
{"ro":"cutremur-in-topul-performantelor.html","old":"să aibă în echipa un","new":"să aibă în echipă un"},
{"ro":"cutremur-in-topul-performantelor.html","old":"în companie cu referențialul","new":"în comparație cu referențialul"},
{"ro":"monologul-lui-edward-prendick.html","old":"grupul zdrențuros a copiilor","new":"grupul zdrențuros al copiilor"},
{"ro":"monologul-lui-edward-prendick.html","old":"unei ealitati care","new":"unei realități care"},
{"ro":"monologul-lui-edward-prendick.html","old":"Cine își asuma temporar","new":"Cine își asumă temporar"},
{"ro":"monologul-lui-edward-prendick.html","old":"dezavantaje eferente","new":"dezavantaje aferente"},
{"ro":"monologul-lui-edward-prendick.html","old":"H.G.Well <em>","new":"H.G. Wells <em>"},
{"ro":"exemplul-de-disponibilitate-al-lui-eisenstein.html","old":"unei imagini oglindită în ideea cunoașterii unei întâmplări care se subtituie","new":"unei imagini oglindite în ideea cunoașterii unei întâmplări care se substituie"},
{"ro":"exemplul-de-disponibilitate-al-lui-eisenstein.html","old":"O imagine oglindită în ideea cunoașterii unei întâmplări care se subtituie","new":"O imagine oglindită în ideea cunoașterii unei întâmplări care se substituie"},
{"ro":"exemplul-de-disponibilitate-al-lui-eisenstein.html","old":"întrebări vă arăta","new":"întrebări va arăta"}
]
EOF
python ro_fix.py --batch corrections/O016/ro_fixes.json 2>&1 | grep -v -i "^ok\|applied" | head -50

# 2026-12-03T12:04:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O016/ro_fixes.json 2>&1 | grep -v ": OK$" | tail -20

# 2026-12-03T12:04:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in $(seq 0 20); do python show_ro.py O016 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt; python -c "
import json,sys
t=open(sys.argv[1],encoding='utf-8').read()
for e in json.load(open(sys.argv[2],encoding='utf-8')):
    if e['new'] not in t: print('MISSING',e['ro'],e['new'])
print('done')" "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt" corrections/O016/ro_fixes.json

# 2026-12-03T12:04:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && export PYTHONIOENCODING=utf-8; for i in $(seq 0 20); do python show_ro.py O016 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt; python -c "
import json,sys
t=open(sys.argv[1],encoding='utf-8').read()
n=0
for e in json.load(open(sys.argv[2],encoding='utf-8')):
    if e['new'] not in t: print('MISSING',e['ro'],e['new'])
    n+=1
print('checked',n)" "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt" corrections/O016/ro_fixes.json

# 2026-12-03T12:04:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && export PYTHONIOENCODING=utf-8; python show_ro.py O016 1 | grep -o "biblioteca ...lii"; grep -c "" /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/all.txt; sed -n 1,60p ro_fix.py

# 2026-12-03T12:04:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat show_ro.py; grep -n "RO\b\|RO =\|BACKUP_RO\|OUT =" pair.py | head; tail -5 ro_fixes.log

# 2026-12-03T12:04:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import json,os,sys
from pair import RO
bad=0;n=0
for e in json.load(open('corrections/O016/ro_fixes.json',encoding='utf-8')):
    t=open(os.path.join(RO,e['ro']),'rb').read().decode('utf-8').replace('\r\n','\n'); n+=1
    if e['new'] not in t or (e['old'] not in e['new'] and t.count(e['old'])): print('CHECK',e['ro'],e['new']); bad+=1
print('checked',n,'bad',bad)"; grep -c "O016\|" ro_fixes.log >/dev/null; grep "$(date +%Y-%m-%d)" ro_fixes.log | grep -c "electus\|cutremur\|monologul-lui\|exemplul-de-disp\|credeti-ca\|doriti-sa\|dominarea\|domino\|domitor\|don-t\|dont-\|nu-incerca\|viseaza\|visele\|propulsati\|dualitatea\|fiecare-trandafir"

# 2026-12-03T12:04:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -o "această întrebare v. arăta\|întrebare v. arăta" "$(python -c 'from pair import RO;print(RO)')/exemplul-de-disponibilitate-al-lui-eisenstein.html"

# 2026-12-03T12:04:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -o "Răspunsul la această .\{0,40\}" "$(python -c 'from pair import RO;print(RO)')/exemplul-de-disponibilitate-al-lui-eisenstein.html"

# 2026-12-03T12:04:59 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O016/ro_fixes_retry.json <<'EOF'
[{"ro":"exemplul-de-disponibilitate-al-lui-eisenstein.html","old":"întrebare vă arăta","new":"întrebare va arăta"}]
EOF
python ro_fix.py --batch corrections/O016/ro_fixes_retry.json
