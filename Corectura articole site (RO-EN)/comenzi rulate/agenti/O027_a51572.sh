# 2026-12-03T12:05:40 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O027

# 2026-12-03T12:05:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O027 && S="C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O027"; mkdir -p "$S"; for i in $(seq 0 17); do python show_ro.py O027 $i > "$S/a$i.txt"; done; wc -c "$S"/*.txt

# 2026-12-03T12:05:54 | 
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O027" && cat a1.txt a2.txt a3.txt

# 2026-12-03T12:05:55 | 
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O027" && cat a4.txt a5.txt a6.txt

# 2026-12-03T19:23:16 | 
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O027" && cat a7.txt a8.txt a9.txt

# 2026-12-03T19:23:25 | 
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O027" && cat a10.txt a11.txt a12.txt

# 2026-12-03T19:23:37 | 
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O027" && cat a13.txt a14.txt a15.txt

# 2026-12-03T19:23:43 | 
cd "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O027" && cat a16.txt a17.txt

# 2026-12-03T19:24:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O027/ro_fixes.json <<'EOF'
[
{"ro":"intrebari-despre-leadership.html","old":"La ce nivel de afli","new":"La ce nivel te afli"},
{"ro":"intrebari-despre-leadership.html","old":"Ce impact are leadershipului tău","new":"Ce impact are leadershipul tău"},
{"ro":"intrebari-despre-leadership.html","old":"importantă trăsătura a leadershipului","new":"importantă trăsătură a leadershipului"},
{"ro":"intrebari-despre-leadership.html","old":"Exista tendința spontană","new":"Există tendința spontană"},
{"ro":"intrebari-despre-leadership.html","old":"cu ceilalți oamenii?","new":"cu ceilalți oameni?"},
{"ro":"intrebari-despre-leadership.html","old":"Aaceastă întrebare","new":"Această întrebare"},
{"ro":"intrebari-despre-leadership.html","old":"oameni are la baza studiul","new":"oameni au la bază studiul"},
{"ro":"intrebari-despre-leadership.html","old":"față de statusul lor emoțional","new":"față de statusul emoțional"},
{"ro":"intrebari-despre-leadership.html","old":"duce adesea echipă la","new":"duce adesea echipa la"},
{"ro":"intrebari-despre-leadership.html","old":"calitate a ta, care o admiră","new":"calitate a ta, pe care o admiră"},
{"ro":"scenariul-de-leadership.html","old":"informație gasită","new":"informație găsită"},
{"ro":"scenariul-de-leadership.html","old":"înțelege...și curajul","new":"înțelege... și curajul"},
{"ro":"scenariul-de-leadership.html","old":"la cea analitica","new":"la cea analitică"},
{"ro":"scenariul-de-leadership.html","old":"sens de control a realității","new":"sens de control al realității"},
{"ro":"scenariul-de-leadership.html","old":"care nu vă plăcea nimănui","new":"care nu va plăcea nimănui"},
{"ro":"leadership-unleashed.html","old":"orice tip ce cerințe","new":"orice tip de cerințe"},
{"ro":"leadership-unleashed.html","old":"nu-și ia lua zborul","new":"nu-și ia zborul"},
{"ro":"leadership-unleashed.html","old":"spațiu restrictionar","new":"spațiu restricționar"},
{"ro":"leadership-unleashed.html","old":"identități de sine continui","new":"identități de sine continue"},
{"ro":"leadership-unleashed.html","old":"nu au ca punct de referință","new":"nu are ca punct de referință"},
{"ro":"leadership-sus-jos.html","old":"iar incercarea de a controla","new":"iar încercarea de a controla"},
{"ro":"leadership-sus-jos.html","old":"evenimentele neasteptate le poate avea","new":"evenimentele neașteptate le pot avea"},
{"ro":"leadership-sus-jos.html","old":"a-i controla si a-i","new":"a-i controla și a-i"},
{"ro":"leadership-sus-jos.html","old":"îndatoriile sale","new":"îndatoririle sale"},
{"ro":"invata-cum-sa-te-faci-remarcat.html","old":"Pitbullul acesta arată la fel","new":"Pitbullul acesta arăta la fel"},
{"ro":"invata-cum-sa-te-faci-remarcat.html","old":"de talie de mare","new":"de talie mare"},
{"ro":"invata-cum-sa-te-faci-remarcat.html","old":"Rezultate ce le obții","new":"Rezultatele ce le obții"},
{"ro":"invata-cum-sa-te-faci-remarcat.html","old":"un atribuit al imaginii","new":"un atribut al imaginii"},
{"ro":"invata-cum-sa-te-faci-remarcat.html","old":"dacă reusesti să","new":"dacă reușești să"},
{"ro":"invata-cum-sa-te-faci-remarcat.html","old":"mai mare avantaj performerilor","new":"mai mare avantaj al performerilor"},
{"ro":"invatati-sa-vedeti.html","old":"Cum poate cnieva să străbată desertul","new":"Cum poate cineva să străbată deșertul"},
{"ro":"invatati-sa-vedeti.html","old":"căile singure de a te forma","new":"căile sigure de a te forma"},
{"ro":"invatati-sa-vedeti.html","old":"de a ajunde cât mai sus","new":"de a ajunge cât mai sus"},
{"ro":"invatati-sa-vedeti.html","old":"de pe urma cărora pot face","new":"de pe urma căreia pot face"},
{"ro":"turnul-de-fildes-al-lui-leon.html","old":"insuﬁcienței","new":"insuficienței"},
{"ro":"turnul-de-fildes-al-lui-leon.html","old":"ceea ce ei resimte","new":"ceea ce ei resimt"},
{"ro":"turnul-de-fildes-al-lui-leon.html","old":"nu-și pierduse căldură sufletească","new":"nu-și pierduse căldura sufletească"},
{"ro":"turnul-de-fildes-al-lui-leon.html","old":"nimeni voie sa pătrundă","new":"nimeni voie să pătrundă"},
{"ro":"les-valses-de-vienne.html","old":"a unei imaginii cu","new":"a unei imagini cu"},
{"ro":"les-valses-de-vienne.html","old":"apoi adăugă niște","new":"apoi adaugă niște"},
{"ro":"les-valses-de-vienne.html","old":"opera imperfecta a naturii","new":"opera imperfectă a naturii"},
{"ro":"les-valses-de-vienne.html","old":"coerente împărțită între cer și rana unei inimi lovită","new":"coerente împărțite între cer și rana unei inimi lovite"},
{"ro":"les-valses-de-vienne.html","old":"vrednică de a cele trei","new":"vrednică de cele trei"},
{"ro":"les-valses-de-vienne.html","old":"să-și găsești","new":"să-ți găsești"},
{"ro":"les-valses-de-vienne.html","old":"irezistibila puterea a celui","new":"irezistibila putere a celui"},
{"ro":"les-valses-de-vienne.html","old":"uneori lăsa loc de umbre","new":"uneori lasă loc de umbre"},
{"ro":"les-valses-de-vienne.html","old":"ție înseți","new":"ție însăți"},
{"ro":"sa-ne-temem-de-noi-insine.html","old":"propriei tale persoanei","new":"propriei tale persoane"},
{"ro":"sa-ne-temem-de-noi-insine.html","old":"la ceea resimțit","new":"la ceea ce e resimțit"},
{"ro":"sa-ne-temem-de-noi-insine.html","old":"posibilitatea de o construi","new":"posibilitatea de a construi"},
{"ro":"sa-ne-temem-de-noi-insine.html","old":"acea normă raționalității","new":"acea normă a raționalității"},
{"ro":"sa-ne-temem-de-noi-insine.html","old":"demarcație intre siguranță","new":"demarcație între siguranță"},
{"ro":"sa-ne-amintim-de-noi-asa-cum-ne-am-privit-pe-noi-insine.html","old":"respecta distanta cuprinderii","new":"respecta distanța cuprinderii"},
{"ro":"sa-ne-amintim-de-noi-asa-cum-ne-am-privit-pe-noi-insine.html","old":"noi am știu să apreciem","new":"noi am știut să apreciem"},
{"ro":"sa-ne-amintim-de-noi-asa-cum-ne-am-privit-pe-noi-insine.html","old":"preparand mai multe","new":"preparând mai multe"},
{"ro":"sa-ne-amintim-de-noi-asa-cum-ne-am-privit-pe-noi-insine.html","old":"nicio rezistentă dură","new":"nicio rezistență dură"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"- Durer și-a manifestat","new":"- Dürer și-a manifestat"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"pe Durer l-a mai interesat","new":"pe Dürer l-a mai interesat"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"nu cumva Durer a ales","new":"nu cumva Dürer a ales"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"Bine, dar pană atunci","new":"Bine, dar până atunci"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"sau independent de gândirea","new":"sau independentă de gândirea"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"are la baza presupunerea","new":"are la bază presupunerea"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"centrală. în perspectiva paralelă","new":"centrală. În perspectiva paralelă"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"India. în acest caz, atât liniile verticale, cât și cele paralele în spațiu, rămânând paralele","new":"India. În acest caz, atât liniile verticale, cât și cele paralele în spațiu, rămân paralele"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"se schimbă. în acest caz, proiecția","new":"se schimbă. În acest caz, proiecția"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"iar ВС sub orizont, punctele A și В fiind","new":"iar BC sub orizont, punctele A și B fiind"},
{"ro":"sa-daruim-cateva-clipe-studiului-perspectivei.html","old":"OB, ОС și OD","new":"OB, OC și OD"},
{"ro":"lexo-expihio-santhe.html","old":"biblioteca aceia secrata care","new":"biblioteca aceea secretă care"},
{"ro":"lexo-expihio-santhe.html","old":"nu se lasa dezvăluită","new":"nu se lasă dezvăluită"},
{"ro":"lexo-expihio-santhe.html","old":"</em>spune Adso. Si brusc","new":"</em> spune Adso. Și brusc"},
{"ro":"viata-de-dincolo-de-experienta-vietii.html","old":"sau de evidenția un aspect","new":"sau de a evidenția un aspect"},
{"ro":"viata-moartea-nemurirea.html","old":"unei lumi aflată în veșnică","new":"unei lumi aflate în veșnică"},
{"ro":"viata-moartea-nemurirea.html","old":"imaginea schimbarii pe care se contureaza","new":"imaginea schimbării pe care se conturează"},
{"ro":"viata-moartea-nemurirea.html","old":"libertății de creației științifice","new":"libertății de creație științifice"},
{"ro":"viata-moartea-nemurirea.html","old":"mesaje idei, senzații","new":"mesaje, idei, senzații"},
{"ro":"life.html","old":"să-mi contruiesc","new":"să-mi construiesc"},
{"ro":"light-of-darkness.html","old":"înțeles că imitare","new":"înțeles ca imitare"},
{"ro":"light-of-darkness.html","old":"ma consumă aproape","new":"mă consumă aproape"},
{"ro":"light-of-darkness.html","old":"se întreabă cel fel de lucruri","new":"se întreabă ce fel de lucruri"},
{"ro":"light-of-darkness.html","old":"plin substanță","new":"plin de substanță"},
{"ro":"light-of-darkness.html","old":"În acest caz, materialului de prezentare","new":"În acest caz, materialul de prezentare"},
{"ro":"light-of-darkness.html","old":"de Mesa Selimovic","new":"de Meša Selimović"},
{"ro":"light-of-darkness.html","old":"de a nu fi nivelul","new":"de a nu fi la nivelul"}
]
EOF
python ro_fix.py --batch corrections/O027/ro_fixes.json 2>&1 | grep -v -i "^ok" | tail -30; python ro_fix.py --help >/dev/null 2>&1; echo done

# 2026-12-03T19:24:33 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O027/ro_fixes.json 2>&1 | grep -v ": OK" | head

# 2026-12-03T19:24:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O027 > /dev/null; for i in $(seq 0 17); do python show_ro.py O027 $i; done > /tmp/o27after.txt; grep -c "" /tmp/o27after.txt; grep -o -E "te afli|Aaceastă|Exista tendința|insuﬁcienței|ВС|ОС|Mesa Selimovic|aceia secrata|ție înseți|să-și găsești" /tmp/o27after.txt

# 2026-12-03T19:24:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n -E "afli|Aaceast|Exista" /tmp/o27after.txt | head; grep -n -iE "path|dir|open\(" ro_fix.py show_ro.py | head -30

# 2026-12-03T19:24:50 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat show_ro.py; head -30 ro_fix.py

# 2026-12-03T19:24:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'EOF'
import json,sys
sys.stdout.reconfigure(encoding="utf-8")
from pair import RO
import os
fx=json.load(open("corrections/O027/ro_fixes.json",encoding="utf-8"))
for x in fx:
    t=open(os.path.join(RO,x["ro"]),encoding="utf-8").read().replace("\r\n","\n")
    if x["old"] in t or x["new"] not in t: print("NOT APPLIED:",x["ro"],x["old"], t.count(x["old"]), t.count(x["new"]))
print(len(fx))
EOF
