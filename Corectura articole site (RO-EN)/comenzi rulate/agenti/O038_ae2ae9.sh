# 2026-12-03T19:25:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O038

# 2026-12-03T19:25:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do echo "=== $i"; python show_ro.py O038 $i; done

# 2026-12-03T19:25:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do echo "=== $i"; python show_ro.py O038 $i | grep -v -E '^\s*<(img|/a>)|<a target="_blank" href=.*\.jpg">$|Imaginea [0-9]+</p>$'; done

# 2026-12-03T19:25:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6 7 8; do echo "=== $i"; python show_ro.py O038 $i; done

# 2026-12-03T19:26:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && head -40 show_ro.py; grep -rl "rightness of wrong" --include=sadeness.html /e/Carte/BB/17\ -\ Site\ Leadership 2>/dev/null | head

# 2026-12-03T19:26:28 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o "rightness of wrong.\{0,200\}" sadeness.html; grep -o ".\{100\}your heart.\{0,50\}" /dev/null; grep -o "examination.\{0,200\}" rough-boy.html

# 2026-12-03T19:26:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 9 10 11 12 13; do echo "=== $i"; python show_ro.py O038 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b2.txt"; for i in 14 15 16 17 18 19; do echo "=== $i"; python show_ro.py O038 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b3.txt"

# 2026-12-03T19:27:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O038 && cat > corrections/O038/ro_fixes.json <<'EOF'
[
{"ro":"victoria-lui-romulus.html","old":"al doilea fiul al său","new":"al doilea fiu al său"},
{"ro":"victoria-lui-romulus.html","old":"cu privire la sensului omului","new":"cu privire la sensul omului"},
{"ro":"victoria-lui-romulus.html","old":"atitudinea ta superioritate","new":"atitudinea ta de superioritate"},
{"ro":"victoria-lui-romulus.html","old":"structurii de leadership al lui Romulus","new":"structurii de leadership a lui Romulus"},
{"ro":"victoria-lui-romulus.html","old":"capacitatea ta de împărtăși","new":"capacitatea ta de a împărtăși"},
{"ro":"trandafirii-au-un-background-trait-la-inaltime.html","old":"un lanț al cărei verigă","new":"un lanț a cărui verigă"},
{"ro":"trandafirii-au-un-background-trait-la-inaltime.html","old":"în același proporții","new":"în aceleași proporții"},
{"ro":"trandafirii-au-un-background-trait-la-inaltime.html","old":"Marquerite Yourcenar","new":"Marguerite Yourcenar"},
{"ro":"rough-boy.html","old":"dintr-un simt superior","new":"dintr-un simț superior"},
{"ro":"run-with-us.html","old":"își trăiește netructat intimitatea","new":"își trăiește netrucat intimitatea"},
{"ro":"run-with-us.html","old":"doar ca să pună la curent","new":"doar ca să te pună la curent"},
{"ro":"run-with-us.html","old":"sau se topindu-se într-un","new":"sau topindu-se într-un"},
{"ro":"run-with-us.html","old":"vieții sufletești al unui creator unic","new":"vieții sufletești a unui creator unic"},
{"ro":"sadeness.html","old":"Aceeasi temă","new":"Aceeași temă"},
{"ro":"sadeness.html","old":"nimic altceva o picătură","new":"nimic altceva decât o picătură"},
{"ro":"sadeness.html","old":"Ceea însoțește o nedumerire","new":"Ceea ce însoțește o nedumerire"},
{"ro":"saltwater.html","old":"sclipirea și framătul","new":"sclipirea și freamătul"},
{"ro":"saltwater.html","old":"într-un singur târâm","new":"într-un singur tărâm"},
{"ro":"saltwater.html","old":"cu alt totul altceva este","new":"și cu totul altceva este"},
{"ro":"saltwater.html","old":"lumina roșiatică a inseratului","new":"lumina roșiatică a înseratului"},
{"ro":"saltwater.html","old":"unei realități receptată doar","new":"unei realități receptate doar"},
{"ro":"saltwater.html","old":"profunzimii ei reflectată prin","new":"profunzimii ei reflectate prin"},
{"ro":"saltwater.html","old":"unei lumi aflată în plină","new":"unei lumi aflate în plină"},
{"ro":"sanctimoris.html","old":"fazele importante ale deveniri totale","new":"fazele importante ale devenirii totale"},
{"ro":"sanctimoris.html","old":"părțile componente a unei șarade","new":"părțile componente ale unei șarade"},
{"ro":"sanctimoris.html","old":"șir interminabil de șoapte și-au făcut loc în mintea mea","new":"șir interminabil de șoapte și-a făcut loc în mintea mea"},
{"ro":"sanctimoris.html","old":"timp de vreo 20 minute","new":"timp de vreo 20 de minute"},
{"ro":"sanctimoris.html","old":"față de căpriciile lumii","new":"față de capriciile lumii"},
{"ro":"sanctimoris.html","old":"unei conștiințe aflată mereu","new":"unei conștiințe aflate mereu"},
{"ro":"sanctimoris.html","old":"te reprezintă de fapt, de fapt intri","new":"te reprezintă de fapt, intri"},
{"ro":"sanctimoris.html","old":"în cazul în există","new":"în cazul în care există"},
{"ro":"sanctimoris.html","old":"evaluarea abilitaților","new":"evaluarea abilităților"},
{"ro":"sanctimoris.html","old":"cu tine însuți și să reușești să te înțelegi","new":"cu tine însuți și reușești să te înțelegi"},
{"ro":"sanctuarium-silentii.html","old":"că eu insumi sunt","new":"că eu însumi sunt"},
{"ro":"sanctuarium-silentii.html","old":"la mine insumi","new":"la mine însumi"},
{"ro":"sanguis-litterae.html","old":"să nu opresc din scris","new":"să nu mă opresc din scris"},
{"ro":"sanguis-litterae.html","old":"memoriei sacre. în timp ce","new":"memoriei sacre, în timp ce"},
{"ro":"sanguis-litterae.html","old":"Si mai departe? La fel Dorian","new":"Și mai departe? La fel cum Dorian"},
{"ro":"spuneti-nu-metodelor-extreme.html","old":"Marii Britanii intre anii","new":"Marii Britanii între anii"},
{"ro":"scala-trium-nominum.html","old":"Dacă îi negi pe Dumnezeu","new":"Dacă îl negi pe Dumnezeu"},
{"ro":"stiinta-si-intangibilul.html","old":"pentru musician","new":"pentru muzician"},
{"ro":"stiinta-si-intangibilul.html","old":"cât de mult il acoperă","new":"cât de mult îl acoperă"},
{"ro":"stiinta-construieste-arta.html","old":"unei realități plină de contraste","new":"unei realități pline de contraste"},
{"ro":"stiinta-construieste-arta.html","old":"unei estetici guvernată de","new":"unei estetici guvernate de"},
{"ro":"stiinta-construieste-arta.html","old":"Savantul francez Rene Descartes","new":"Savantul francez René Descartes"},
{"ro":"stiinta-construieste-arta.html","old":"ale modulului de a aborda","new":"ale modului de a aborda"},
{"ro":"stiinta-construieste-arta.html","old":"o anumită o formă","new":"o anumită formă"},
{"ro":"stiinta-construieste-arta.html","old":"unei așa zise relații","new":"unei așa-zise relații"},
{"ro":"stiinta-construieste-arta.html","old":"dimensiuni intrinseci ale ființei umane","new":"dimensiuni intrinseci a ființei umane"},
{"ro":"stiinta-construieste-arta.html","old":"cu lait-motivul tău","new":"cu laitmotivul tău"},
{"ro":"stiinta-construieste-arta.html","old":"aventurii numită cunoaștere","new":"aventurii numite cunoaștere"},
{"ro":"stiinta-absolutului.html","old":"și ceea ce ceea ce nu se vede","new":"și ceea ce nu se vede"},
{"ro":"locul-stiintei-in-leadership.html","old":"se raportează direct calității de a fi sensibil","new":"se raportează direct la calitatea de a fi sensibil"},
{"ro":"locul-stiintei-in-leadership.html","old":"o rară doza de talent","new":"o rară doză de talent"},
{"ro":"locul-stiintei-in-leadership.html","old":"atrage întâi atenție, abia","new":"atrage întâi atenția, abia"},
{"ro":"scientia-deorum.html","old":"l-am intrebat","new":"l-am întrebat"},
{"ro":"scriptorem-serpentis.html","old":"ceea ce scriam devinea","new":"ceea ce scriam devenea"},
{"ro":"scriptorem-serpentis.html","old":"îmi absoarbea o fărâmă","new":"îmi absorbea o fărâmă"}
]
EOF
python ro_fix.py --batch corrections/O038/ro_fixes.json 2>&1 | tail -30

# 2026-12-04T00:22:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n '28,200p' INSTRUCTIONS_RO.md; python ro_fix.py --batch corrections/O038/ro_fixes.json 2>&1 | head -0; 

# 2026-12-04T00:23:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "ROOT\|RO_DIR\|ro_dir\|Principal" ro_fix.py | head -5

# 2026-12-04T00:23:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && head -30 ro_fix.py

# 2026-12-04T00:23:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -c "" ro_fixes.log; grep -E "victoria-lui-romulus|trandafirii-au|rough-boy|run-with-us|sadeness|saltwater" ro_fixes.log | tail -25 | cut -f2-

# 2026-12-04T00:23:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O038/ro_fixes2.json <<'EOF'
[
{"ro":"stiinta-si-intangibilul.html","old":"la statutul de la \"gândire superioară\"","new":"la statutul de \"gândire superioară\""},
{"ro":"rough-boy.html","old":"norme de consum a fanteziei","new":"norme de consum al fanteziei"},
{"ro":"sanctimoris.html","old":"diferență foarte mare între ele două","new":"diferență foarte mare între cele două"},
{"ro":"spuneti-nu-metodelor-extreme.html","old":"față de rezultatele sale slabe","new":"față de rezultatele lor slabe"},
{"ro":"spuneti-nu-metodelor-extreme.html","old":"pe oameni de partea sa.","new":"pe oameni de partea lor."}
]
EOF
python ro_fix.py --batch corrections/O038/ro_fixes2.json
