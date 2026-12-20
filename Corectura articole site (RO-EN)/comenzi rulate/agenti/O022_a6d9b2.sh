# 2026-12-03T12:04:33 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O022

# 2026-12-03T12:04:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O022 && for i in $(seq 0 22); do echo "=== $i"; python show_ro.py O022 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o022.txt"; wc -c "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o022.txt"

# 2026-12-03T12:05:33 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,40p show_ro.py | head -40; grep -rl "how-to-gain-popularity.html" --include=*.py . | head

# 2026-12-03T12:05:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,sys,re
sys.stdout.reconfigure(encoding='utf-8')
b=json.load(open('batches/O022.json',encoding='utf-8'))
print(b[0].keys())
for i,k in [(1,'valid|vent|parrot|brush'),(21,'excellence'),(7,'detriment'),(17,'Irish|slim|weight'),(16,'indicat')]:
  for p in b[i].get('en_paras',[]):
    if re.search(k,p,re.I): print(i,re.sub('<[^>]+>','',p)[:600]); print()
"

# 2026-12-03T12:05:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls; grep -n "EN\|en_dir\|path" ro_fix.py | head -20

# 2026-12-03T12:05:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,12p ro_fix.py; grep -n "^EN\|EN *=" *.py | head

# 2026-12-03T12:05:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import sys,re,os
sys.stdout.reconfigure(encoding='utf-8')
from pair import EN
for f,k in [('how-can-leadership-become-cheaper.html','brush in'),('how-to-gain-popularity.html','area of excellence'),('how-do-you-start-a-world-war.html','detriment'),('how-leadership-is-manifested.html','three weeks'),('how-much-does-the-painting-cost.html','raport|continu')]:
  t=open(os.path.join(EN,f),encoding='utf-8',errors='replace').read()
  for m in re.finditer(k,t,re.I): print(f, re.sub('<[^>]+>','',t[max(0,m.start()-250):m.end()+150])); print()
"

# 2026-12-03T12:06:15 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O022/ro_fixes.json <<'EOF'
[
{"ro":"cum-poate-deveni-leadershipul-ieftin.html","old":"Adica, știi tu","new":"Adică, știi tu"},
{"ro":"cum-poate-deveni-leadershipul-ieftin.html","old":"Înseamnă te dai mare","new":"Înseamnă să te dai mare"},
{"ro":"cum-poate-deveni-leadershipul-ieftin.html","old":"pe plan știintific","new":"pe plan științific"},
{"ro":"cum-poate-deveni-leadershipul-ieftin.html","old":"mână și valind teorii","new":"mână și validând teorii"},
{"ro":"cum-poate-deveni-leadershipul-ieftin.html","old":"este puterera ta","new":"este puterea ta"},
{"ro":"cum-poate-deveni-leadershipul-ieftin.html","old":"configurarea acelor realități pe nimeni","new":"configurarea acelor realități pe care nimeni"},
{"ro":"cum-poate-deveni-leadershipul-ieftin.html","old":"configurezi acele realități pe nimeni","new":"configurezi acele realități pe care nimeni"},
{"ro":"cum-poate-deveni-leadershipul-ieftin.html","old":"Si prin tot ceea ce creezi","new":"Și prin tot ceea ce creezi"},
{"ro":"cum-poate-deveni-leadershipul-ieftin.html","old":"pe care si-o formează","new":"pe care și-o formează"},
{"ro":"tu-cum-iti-demonstrezi-performanta.html","old":"cu ceilalți oamenii?","new":"cu ceilalți oameni?"},
{"ro":"ce-nume-dai-la-ceea-ce-simti-acum.html","old":"experiența de viața pe care","new":"experiența de viață pe care"},
{"ro":"ce-nume-dai-la-ceea-ce-simti-acum.html","old":"trăirii unui poveștii","new":"trăirii unei povești"},
{"ro":"ce-nume-dai-la-ceea-ce-simti-acum.html","old":"tale depinde capacitatea","new":"tale depinde de capacitatea"},
{"ro":"cum-te-pozitionezi-fata-de-schimbare.html","old":"se întâmpla în jurul tău","new":"se întâmplă în jurul tău"},
{"ro":"cum-te-pozitionezi-fata-de-schimbare.html","old":"viitoare are faptelor","new":"viitoare ale faptelor"},
{"ro":"cum-te-pozitionezi-fata-de-schimbare.html","old":"calitate a ta, care o admiră","new":"calitate a ta, pe care o admiră"},
{"ro":"cum-te-pozitionezi-fata-de-schimbare.html","old":"este constituită ființă umană","new":"este constituită ființa umană"},
{"ro":"cum-te-pozitionezi-fata-de-schimbare.html","old":"în nici într-un caz","new":"în niciun caz"},
{"ro":"cum-te-pozitionezi-fata-de-schimbare.html","old":"partea stânga sau","new":"partea stângă sau"},
{"ro":"cum-iti-demonstrezi-maretia.html","old":"căreia să i te se conformezi","new":"căreia să i te conformezi"},
{"ro":"cum-iti-demonstrezi-maretia.html","old":"Succesul în viața nu","new":"Succesul în viață nu"},
{"ro":"cum-iti-demonstrezi-maretia.html","old":"Berlinez\"a mărturisit","new":"Berlinez\" a mărturisit"},
{"ro":"cum-iti-demonstrezi-maretia.html","old":"valori, altfel încât","new":"valori, astfel încât"},
{"ro":"cum-iti-demonstrezi-maretia.html","old":"francezAntoine de Saint-Exupery","new":"francez Antoine de Saint-Exupéry"},
{"ro":"cum-iti-demonstrezi-maretia.html","old":"unei dorințe valabilă astăzi","new":"unei dorințe valabile astăzi"},
{"ro":"cum-se-incepe-un-razboi-mondial.html","old":"devenit un kitch","new":"devenit un kitsch"},
{"ro":"cum-se-incepe-un-razboi-mondial.html","old":"ceea ce i-a bineînțeles i-a supărat","new":"ceea ce bineînțeles i-a supărat"},
{"ro":"cum-se-incepe-un-razboi-mondial.html","old":"Arta răboiului","new":"Arta războiului"},
{"ro":"cum-se-incepe-un-razboi-mondial.html","old":"spună cineva ca rușii","new":"spună cineva că rușii"},
{"ro":"cum-transformi-un-theodor-dreiser-intr-un-emile-zola.html","old":"Cum spuneam, impreună","new":"Cum spuneam, împreună"},
{"ro":"cum-devine-cineva-eisenstein.html","old":"de exprimare ale creație,","new":"de exprimare ale creației,"},
{"ro":"cum-devine-cineva-eisenstein.html","old":"are tendința se opune","new":"are tendința să se opună"},
{"ro":"cum-devine-cineva-eisenstein.html","old":"unei bune funcționari","new":"unei bune funcționări"},
{"ro":"cum-devine-cineva-eisenstein.html","old":"Editura Tineretului, 1966.</span>","new":"Editura Tineretului, 1966."},
{"ro":"cum-se-nasc-faptele-mari.html","old":"cultivarea spiritul inventiv","new":"cultivarea spiritului inventiv"},
{"ro":"cum-se-nasc-faptele-mari.html","old":"într-un anumit mod anumit contra","new":"într-un anumit mod contra"},
{"ro":"cum-se-nasc-faptele-mari.html","old":"simțurilor, intuititei,","new":"simțurilor, intuiției,"},
{"ro":"cum-se-nasc-faptele-mari.html","old":"rolul activ si esențial","new":"rolul activ și esențial"},
{"ro":"ce-fericita-trebuie-sa-fie-papusa-asta.html","old":"autenticității sau sincerități,","new":"autenticității sau sincerității,"},
{"ro":"cat-de-important-este-timpul.html","old":"atât de plin ce celuloid","new":"atât de plin de celuloid"},
{"ro":"cat-de-important-este-timpul.html","old":"experienței și abilitaților","new":"experienței și abilităților"},
{"ro":"cat-de-important-este-timpul.html","old":"aparențe sau de forța lăuntrică","new":"aparențe sau de forță lăuntrică"},
{"ro":"cat-de-important-este-timpul.html","old":"întrecere a cărei favorite","new":"întrecere ale cărei favorite"},
{"ro":"cat-de-important-este-timpul.html","old":"cu trudă și entuziam","new":"cu trudă și entuziasm"},
{"ro":"cum-sa-livrezi-leadershipul.html","old":"propriei tale ființei","new":"propriei tale ființe"},
{"ro":"cum-sa-livrezi-leadershipul.html","old":"zona de influența pe care","new":"zona de influență pe care"},
{"ro":"modul-de-manifestare-al-leadershipului.html","old":"ameliorare. între timp","new":"ameliorare. Între timp"},
{"ro":"modul-de-manifestare-al-leadershipului.html","old":"doctorul poate de felul","new":"doctorul poate fi de felul"},
{"ro":"modul-de-manifestare-al-leadershipului.html","old":"și ceea nu se vede","new":"și ceea ce nu se vede"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"ale realități asupra căreia","new":"ale realității asupra căreia"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"de a învesti în","new":"de a investi în"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"ale mediul extern","new":"ale mediului extern"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"capacității de utiliza","new":"capacității de a utiliza"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"preț care continua să crească","new":"preț care continuă să crească"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"o recomand tututor","new":"o recomand tuturor"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"Însăși faptul de a te axa","new":"Însuși faptul de a te axa"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"recomanda celorlați","new":"recomanda celorlalți"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"pe care tebuie să le parcurgă","new":"pe care trebuie să le parcurgă"},
{"ro":"dar-tabloul-cat-ar-costa.html","old":"Aceste configurați pot","new":"Aceste configurații pot"},
{"ro":"a-fi-un-lider-adevarat.html","old":"o premiză de încredere, o premiză de abundență sau de creștere a valorii, o premiză de creare a condițiilor de câștig, premiza de a acoperi o zonă mare de impact și premiza de la care","new":"o premisă de încredere, o premisă de abundență sau de creștere a valorii, o premisă de creare a condițiilor de câștig, premisa de a acoperi o zonă mare de impact și premisa de la care"},
{"ro":"a-fi-un-lider-adevarat.html","old":"sunt de ordine valoric","new":"sunt de ordin valoric"},
{"ro":"castigati-popularitate.html","old":"exercitării competentelor","new":"exercitării competențelor"},
{"ro":"castigati-popularitate.html","old":"să te înconjuri o lumină","new":"să te înconjuri de o lumină"},
{"ro":"castigati-popularitate.html","old":"orice formă de voluntară de auto-examinare","new":"orice formă voluntară de auto-examinare"},
{"ro":"castigati-popularitate.html","old":"la nivel conștiință a faptelor","new":"la nivel de conștiință a faptelor"},
{"ro":"castigati-popularitate.html","old":"cuprinzătoare a leadershipul tău","new":"cuprinzătoare a leadershipului tău"},
{"ro":"castigati-popularitate.html","old":"controlezi în totalitatea aria","new":"controlezi în totalitate aria"},
{"ro":"castigati-popularitate.html","old":"prisma unui apropieri","new":"prisma unei apropieri"},
{"ro":"castigati-popularitate.html","old":"care transforma valoarea","new":"care transformă valoarea"},
{"ro":"castigati-popularitate.html","old":"binelui sau raului","new":"binelui sau răului"},
{"ro":"castigati-popularitate.html","old":"atenția oamenilor asupra, rămân","new":"atenția oamenilor asupra ta, rămân"},
{"ro":"castigati-popularitate.html","old":"Cum se aria ta de excelență?","new":"Cum se prezintă aria ta de excelență?"},
{"ro":"castigati-popularitate.html","old":"să te faci de rușine.?","new":"să te faci de rușine."}
]
EOF
python ro_fix.py --batch corrections/O022/ro_fixes.json 2>&1 | grep -v -i "^ok" | head -40

# 2026-12-03T19:23:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && tail -60 ro_fixes.log | grep -v ": OK" | tail -20; grep -c "" corrections/O022/ro_fixes.json; grep -c "O022\|" ro_fixes.log >/dev/null; tail -35 ro_fixes.log | cut -c1-150

# 2026-12-03T19:23:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'EOF'
import json,sys
sys.stdout.reconfigure(encoding='utf-8')
log=open('ro_fixes.log',encoding='utf-8').read()
e=json.load(open('corrections/O022/ro_fixes.json',encoding='utf-8'))
rest=[x for x in e if (x['ro']+'\t'+x['old']+'\t->') not in log]
print(len(e),len(rest))
json.dump(rest,open('corrections/O022/ro_fixes_rest.json','w',encoding='utf-8'),ensure_ascii=False,indent=0)
EOF

# 2026-12-03T19:23:14 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 12,40p ro_fix.py; rm corrections/O022/ro_fixes_rest.json
