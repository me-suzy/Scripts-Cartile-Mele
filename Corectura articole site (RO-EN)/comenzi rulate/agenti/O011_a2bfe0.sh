# 2026-12-03T07:06:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O011

# 2026-12-03T12:01:59 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls corrections/O011 2>&1; cat corrections/O011/*.json 2>/dev/null | head -100

# 2026-12-03T12:02:01 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O011 $i; done

# 2026-12-03T12:02:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do python show_ro.py O011 $i; done

# 2026-12-03T12:02:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10; do python show_ro.py O011 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o11b.txt; echo ok

# 2026-12-03T12:02:33 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13 14; do python show_ro.py O011 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o11c.txt; for i in 15 16 17 18; do python show_ro.py O011 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o11d.txt; echo ok

# 2026-12-03T12:03:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O011 && cat > corrections/O011/ro_fixes.json <<'EOF'
[
{"ro":"evitati-situatiile-riscante.html","old":"fără se gândească vreo clipă","new":"fără să se gândească vreo clipă"},
{"ro":"evitati-situatiile-riscante.html","old":"Ei trebuie fie pregătiți","new":"Ei trebuie să fie pregătiți"},
{"ro":"evitati-situatiile-riscante.html","old":"oamenilor este similar cu aruncarea","new":"oamenilor este similară cu aruncarea"},
{"ro":"azerbaijan.html","old":"Linia melodia freamătă","new":"Linia melodică freamătă"},
{"ro":"azerbaijan.html","old":"reascultand-o","new":"reascultând-o"},
{"ro":"azerbaijan.html","old":"ar încearcă să-mi stârnească","new":"ar încerca să-mi stârnească"},
{"ro":"azerbaijan.html","old":"neghiob ce se lăsă cuprins","new":"neghiob ce se lasă cuprins"},
{"ro":"azerbaijan.html","old":"fără să inregistreze","new":"fără să înregistreze"},
{"ro":"azerbaijan.html","old":"alfabetele de pe Tlon","new":"alfabetele de pe Tlön"},
{"ro":"intoarcerea-in-timp-pana-la-inceputuri.html","old":"oricăror intervenii","new":"oricăror intervenții"},
{"ro":"intoarcerea-in-timp-pana-la-inceputuri.html","old":"identități necontrafacute","new":"identități necontrafăcute"},
{"ro":"intoarcerea-in-timp-pana-la-inceputuri.html","old":"activată și configurata","new":"activată și configurată"},
{"ro":"intoarcerea-in-timp-pana-la-inceputuri.html","old":"</a></span> (Thomas Harris)","new":"</a> (Thomas Harris)"},
{"ro":"teme-te-de-uneltiri-in-pofida-propunerilor-care-ti-se-vor-face.html","old":"Maiestatea Sa vă urca","new":"Maiestatea Sa va urca"},
{"ro":"teme-te-de-uneltiri-in-pofida-propunerilor-care-ti-se-vor-face.html","old":"fratelui meu Neferu, mă îngrijorează","new":"fratelui meu Neferu mă îngrijorează"},
{"ro":"teme-te-de-uneltiri-in-pofida-propunerilor-care-ti-se-vor-face.html","old":"protejat în față oricăror","new":"protejat în fața oricăror"},
{"ro":"teme-te-de-uneltiri-in-pofida-propunerilor-care-ti-se-vor-face.html","old":"Keops si conjuratia Ibisului","new":"Keops și conjurația Ibisului"},
{"ro":"fii-un-jucator-de-exceptie.html","old":"se auto-exlude","new":"se auto-exclude"},
{"ro":"fii-un-jucator-de-exceptie.html","old":"dai mai multa dovadă","new":"dai mai multă dovadă"},
{"ro":"fii-un-jucator-de-exceptie.html","old":"în nici într-un caz nu se vor","new":"în niciun caz nu se vor"},
{"ro":"be-by-my-side.html","old":"fără te îndepărtezi","new":"fără să te îndepărtezi"},
{"ro":"be-by-my-side.html","old":"de Saint Exupery","new":"de Saint-Exupéry"},
{"ro":"fii-cu-un-pas-inaintea-celorlalti.html","old":"Mai mult că sigur","new":"Mai mult ca sigur"},
{"ro":"fii-cu-un-pas-inaintea-celorlalti.html","old":"însă, nici unul nu a reușit","new":"însă niciunul nu a reușit"},
{"ro":"fii-cu-un-pas-inaintea-celorlalti.html","old":"promovare a capacitaților","new":"promovare a capacităților"},
{"ro":"fii-cu-un-pas-inaintea-celorlalti.html","old":"Cea mai eficientă metoda","new":"Cea mai eficientă metodă"},
{"ro":"fii-creatia-orizontului-care-isi-dezvaluie-infinitul.html","old":"Ori Dumnezeu, ca să sufle","new":"Or Dumnezeu, ca să sufle"},
{"ro":"fii-vederea-intr-o-lume-oarba.html","old":"în lumea șiinței","new":"în lumea științei"},
{"ro":"fii-vederea-intr-o-lume-oarba.html","old":"într-un spațiul al libertății","new":"într-un spațiu al libertății"},
{"ro":"fii-vederea-intr-o-lume-oarba.html","old":"pe marile unei Odisei","new":"pe mările unei Odisei"},
{"ro":"frumusetea-nevazuta-decat-de-ochiul-care-isi-contempla-taina.html","old":"expediții în labirintului sufletului","new":"expediții în labirintul sufletului"},
{"ro":"frumusetea-nevazuta-decat-de-ochiul-care-isi-contempla-taina.html","old":"de Mesa Selimovic","new":"de Meša Selimović"},
{"ro":"frumusetea-nevazuta-decat-de-ochiul-care-isi-contempla-taina.html","old":"Îmi închipuiesc că spațiul","new":"Îmi închipui că spațiul"},
{"ro":"a-deveni-tu-insuti-in-lumea-stiintei.html","old":"hrănea din coincidentele","new":"hrănea din coincidențele"},
{"ro":"a-deveni-tu-insuti-in-lumea-stiintei.html","old":"ființei care te înălță spre măreție, raportându-te","new":"ființei care te înalță spre măreție, raportându-te"},
{"ro":"a-deveni-tu-insuti-in-lumea-stiintei.html","old":"ființei care te înălță spre măreție rezidă","new":"ființei care te înalță spre măreție rezidă"},
{"ro":"a-deveni-tu-insuti-in-lumea-stiintei.html","old":"vederea dobândiri unui","new":"vederea dobândirii unui"},
{"ro":"a-deveni-tu-insuti-in-lumea-stiintei.html","old":"își atinge adevărată valoare","new":"își atinge adevărata valoare"},
{"ro":"a-deveni-tu-insuti-in-lumea-stiintei.html","old":"Fulcanelli, a cărui constatări","new":"Fulcanelli, ale cărui constatări"},
{"ro":"a-deveni-tu-insuti-in-lumea-stiintei.html","old":"de a nu aventura prea mult","new":"de a nu ne aventura prea mult"},
{"ro":"inainte-ca-ochiul-sa-si-fi-terminat-privirea.html","old":"decât și-a putea imagina","new":"decât și-ar putea imagina"},
{"ro":"inainte-ca-ochiul-sa-si-fi-terminat-privirea.html","old":"importanța în viață discretă","new":"importanța în viața discretă"},
{"ro":"inainte-ca-ochiul-sa-si-fi-terminat-privirea.html","old":"următoarea piatra de temelie","new":"următoarea piatră de temelie"},
{"ro":"between-heaven-and-earth.html","old":"unei conștiințe tulbure aflate","new":"unei conștiințe tulburi aflate"},
{"ro":"between-heaven-and-earth.html","old":"asta fiindcă simplă angajare","new":"asta fiindcă simpla angajare"},
{"ro":"between-heaven-and-earth.html","old":"totuși este adevarat","new":"totuși este adevărat"},
{"ro":"between-heaven-and-earth.html","old":"deasupra condiție de muritor","new":"deasupra condiției de muritor"},
{"ro":"between-heaven-and-earth.html","old":"argumentul grijei","new":"argumentul grijii"},
{"ro":"between-heaven-and-earth.html","old":"deoarece experienta acumulată","new":"deoarece experiența acumulată"},
{"ro":"dincolo-de-invizibil.html","old":"mari descoperiri a tuturor timpurilor","new":"mari descoperiri ale tuturor timpurilor"},
{"ro":"dincolo-de-invizibil.html","old":"o licoare magica","new":"o licoare magică"},
{"ro":"dincolo-de-invizibil.html","old":"Gyges, pastorul","new":"Gyges, păstorul"},
{"ro":"dincolo-de-invizibil.html","old":"strecoare fără nici un fel","new":"strecoare fără niciun fel"},
{"ro":"dincolo-de-invizibil.html","old":"să lase nici un fel","new":"să lase niciun fel"},
{"ro":"dincolo-de-invizibil.html","old":"să facă ceea știu","new":"să facă ceea ce știu"},
{"ro":"dincolo-de-invizibil.html","old":"lucrurile care le știe deja","new":"lucrurile pe care le știe deja"},
{"ro":"dincolo-de-limita-durerii-este-un-spatiu-al-revelatiei.html","old":"altă forță care mă poate împinge","new":"altă forță care o poate împinge"},
{"ro":"dincolo-de-negura-alchimiei.html","old":"să le las dospit","new":"să le las la dospit"},
{"ro":"dincolo-de-negura-alchimiei.html","old":"sublimare identitarã","new":"sublimare identitară"},
{"ro":"dincolo-de-negura-alchimiei.html","old":"înțelepciune, mister responsabilitate","new":"înțelepciune, mister, responsabilitate"},
{"ro":"dincolo-de-negura-alchimiei.html","old":"să se dezvolte și dobândească","new":"să se dezvolte și să dobândească"},
{"ro":"dincolo-de-vazul-lumii-inima-vede-adevarul.html","old":"pas al suroriii mele","new":"pas al surorii mele"},
{"ro":"dincolo-de-ceea-ce-poate-fi-vazut.html","old":"Ori în această topografie","new":"Or în această topografie"},
{"ro":"dincolo-de-ceea-ce-poate-fi-vazut.html","old":"într-un universul vast","new":"într-un univers vast"}
]
EOF
python ro_fix.py --batch corrections/O011/ro_fixes.json 2>&1 | tail -30

# 2026-12-03T12:03:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O011/ro_fixes.json 2>&1 | grep -v ": OK" | head; echo; python ro_fix.py --batch corrections/O011/ro_fixes.json 2>&1 | grep -c ": OK"

# 2026-12-03T12:03:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in $(seq 0 18); do python show_ro.py O011 $i; done > /tmp/o11all.txt; python -c "
import json
t=open('/tmp/o11all.txt',encoding='utf-8').read()
for e in json.load(open('corrections/O011/ro_fixes.json',encoding='utf-8')):
    if e['new'] not in t: print('MISSING',e['new'])
print('done')
"

# 2026-12-03T12:03:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,sys
t=open(sys.argv[1],encoding='utf-8').read()
for e in json.load(open('corrections/O011/ro_fixes.json',encoding='utf-8')):
    if e['new'] not in t: print('MISSING',e['new'])
print('done')
" /tmp/o11all.txt

# 2026-12-03T12:03:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import json,sys
t=open(sys.argv[1],encoding='utf-8').read()
for e in json.load(open('corrections/O011/ro_fixes.json',encoding='utf-8')):
    if e['new'] not in t: print('MISSING',e['new'])
print('done')
" /tmp/o11all.txt

# 2026-12-03T12:03:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && wc -c /tmp/o11all.txt; PYTHONIOENCODING=utf-8 python show_ro.py O011 3 | grep -o "Maiestatea Sa v. urca"; PYTHONIOENCODING=utf-8 python show_ro.py O011 17 | grep -o "al surori*i mele"

# 2026-12-03T12:03:50 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && head -80 ro_fix.py; grep -n "def \|path\|open(" show_ro.py | head -30

# 2026-12-03T12:03:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -c "" ro_fixes.log; PYTHONIOENCODING=utf-8 python -c "
import json,sys
L=open('ro_fixes.log',encoding='utf-8').read()
n=0
for e in json.load(open('corrections/O011/ro_fixes.json',encoding='utf-8')):
    if (e['ro']+'\t'+e['old']+'\t->\t'+e['new']) not in L: print('NOT LOGGED',e['ro'],e['old'])
    else: n+=1
print(n)
"
