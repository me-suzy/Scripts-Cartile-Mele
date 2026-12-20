# 2026-12-03T19:25:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O039

# 2026-12-03T19:25:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O039 $i; done

# 2026-12-03T19:25:49 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do python show_ro.py O039 $i; done

# 2026-12-03T19:26:03 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10; do python show_ro.py O039 $i; done

# 2026-12-03T19:26:18 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13; do python show_ro.py O039 $i; done

# 2026-12-03T19:26:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 14 15 16 17; do python show_ro.py O039 $i; done

# 2026-12-03T19:26:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 18 19 20; do python show_ro.py O039 $i; done

# 2026-12-03T19:27:09 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O039 && cat > corrections/O039/ro_fixes.json <<'EOF'
[
{"ro":"stilizarea-din-a-doua-mana-in-cinematografie.html","old":"Acest proces poate implică folosirea","new":"Acest proces poate implica folosirea"},
{"ro":"stilizarea-din-a-doua-mana-in-cinematografie.html","old":"Editura Tineretului, 1966.</span></p>","new":"Editura Tineretului, 1966.</p>"},
{"ro":"priveste-ma-dincolo-de-cele-ce-se-vad.html","old":"confortabil si echilibrat","new":"confortabil și echilibrat"},
{"ro":"priveste-ma-dincolo-de-cele-ce-se-vad.html","old":"Sincer cu tine însuti","new":"Sincer cu tine însuți"},
{"ro":"priveste-ma-dincolo-de-cele-ce-se-vad.html","old":"iar perechea ei face ecoului trăirilor","new":"iar perechea ei face ecou trăirilor"},
{"ro":"priveste-ma-dincolo-de-cele-ce-se-vad.html","old":"diafane și evanescent\"","new":"diafane și evanescente\""},
{"ro":"priveste-ma-dincolo-de-cele-ce-se-vad.html","old":"nu intră niciodată conflict","new":"nu intră niciodată în conflict"},
{"ro":"priveste-ma-cu-ochii-indreptati-spre-eternitate.html","old":"căutare înălțătoare a adevărului interior\".","new":"căutare înălțătoare a adevărului interior."},
{"ro":"priveste-ma-cu-ochii-indreptati-spre-eternitate.html","old":"\"Mică Sirenă:\"","new":"\"Mica Sirenă:\""},
{"ro":"priveste-ma-cu-ochii-indreptati-spre-eternitate.html","old":"la suprafața marii fără","new":"la suprafața mării fără"},
{"ro":"priveste-ma-cu-ochii-indreptati-spre-eternitate.html","old":"florile cele frumoasă","new":"florile cele frumoase"},
{"ro":"priveste-ma-cu-ochii-indreptati-spre-eternitate.html","old":"vederii, viziuni, și","new":"vederii, viziunii, și"},
{"ro":"priveste-ma-cu-ochii-indreptati-spre-eternitate.html","old":"artist ajuns vârsta deplinei","new":"artist ajuns la vârsta deplinei"},
{"ro":"priveste-ma-cu-ochii-simturilor.html","old":"artistului să lasă loc","new":"artistului lasă loc"},
{"ro":"priveste-ma-cu-ochii-simturilor.html","old":"Prin astfel comparație","new":"Prin astfel de comparație"},
{"ro":"priveste-ma-cu-ochii-mintii-sau-chiar-cu-privirea-reala.html","old":"când se lăsă purtată","new":"când se lasă purtată"},
{"ro":"priveste-ma-cu-ochii-mintii-sau-chiar-cu-privirea-reala.html","old":"Poți creezi o imagine","new":"Poți să creezi o imagine"},
{"ro":"priveste-ma-cu-ochii-mintii-sau-chiar-cu-privirea-reala.html","old":"acea realitatea dintre realități","new":"acea realitate dintre realități"},
{"ro":"pe-curand-eu-insumi.html","old":"dăm vina cineva","new":"dăm vina pe cineva"},
{"ro":"pe-curand-eu-insumi.html","old":"înainte a se produce","new":"înainte de a se produce"},
{"ro":"pe-curand-eu-insumi.html","old":"unei alte laturi ale personalității tale?","new":"unei alte laturi a personalității tale?"},
{"ro":"pe-curand-eu-insumi.html","old":"unei alte laturi ale personalității tale, înseamnă","new":"unei alte laturi a personalității tale, înseamnă"},
{"ro":"pe-curand-eu-insumi.html","old":"înainte de a conecta la ceilalți","new":"înainte de a te conecta la ceilalți"},
{"ro":"vederea-celor-tainuite-in-adanc.html","old":"legii lui Kirchoff","new":"legii lui Kirchhoff"},
{"ro":"vederea-celor-tainuite-in-adanc.html","old":"\"intuneric\"","new":"\"întuneric\""},
{"ro":"vederea-celor-tainuite-in-adanc.html","old":"să raspundă la","new":"să răspundă la"},
{"ro":"vederea-celor-tainuite-in-adanc.html","old":"se cuvinte să apelăm","new":"se cuvine să apelăm"},
{"ro":"vederea-celor-tainuite-in-adanc.html","old":"aparținând avocatulului","new":"aparținând avocatului"},
{"ro":"cauta-ma-cu-ochii-cu-care-privesti-cealalta-fata-a-lumii.html","old":"sfârșit vă fi mântuit","new":"sfârșit va fi mântuit"},
{"ro":"cauta-ma-cu-ochii-cu-care-privesti-cealalta-fata-a-lumii.html","old":"ca partener a lui Dumnezeu","new":"ca partener al lui Dumnezeu"},
{"ro":"cauta-ma-cu-ochii-cu-care-privesti-cealalta-fata-a-lumii.html","old":"Mă înclin în fata","new":"Mă înclin în fața"},
{"ro":"self-control.html","old":"apărări foarte vulnerabilă","new":"apărări foarte vulnerabile"},
{"ro":"self-control.html","old":"Adrian Leverkuhn","new":"Adrian Leverkühn"},
{"ro":"self-control.html","old":"din lung metrajul realității","new":"din lungmetrajul realității"},
{"ro":"imaginea-de-sine.html","old":"este om care se afunda","new":"este un om care se afundă"},
{"ro":"imaginea-de-sine.html","old":"nu-i cunosti autorul","new":"nu-i cunoști autorul"},
{"ro":"self-leadership.html","old":"să te ridici in fruntea","new":"să te ridici în fruntea"},
{"ro":"self-leadership.html","old":"inspiră idea de","new":"inspiră ideea de"},
{"ro":"self-leadership.html","old":"să înfãptuiesc","new":"să înfăptuiesc"},
{"ro":"self-leadership.html","old":"Arturo Perez-Reverte","new":"Arturo Pérez-Reverte"},
{"ro":"cautarea-de-sine.html","old":"pline de dorinți omenești","new":"pline de dorințe omenești"},
{"ro":"cautarea-de-sine.html","old":"abandonându-se mod repetat","new":"abandonându-se în mod repetat"},
{"ro":"autoformarea-in-leadership-de-la-creatie-la-practica.html","old":"scrisă de Arthur Philips","new":"scrisă de Arthur Phillips"},
{"ro":"autoformarea-in-leadership-de-la-creatie-la-practica.html","old":"unei auto-transformi","new":"unei auto-transformări"},
{"ro":"autoformarea-in-leadership-de-la-creatie-la-practica.html","old":"curajos, său mult prea","new":"curajos, sau mult prea"},
{"ro":"autoformarea-in-leadership-de-la-creatie-la-practica.html","old":"</span> implica schimbarea","new":"</span> implică schimbarea"},
{"ro":"autoformarea-in-leadership-de-la-creatie-la-practica.html","old":"Arthur, Phillips - ","new":"Arthur Phillips - "},
{"ro":"senianymo.html","old":"într-un spațiul dublu","new":"într-un spațiu dublu"},
{"ro":"senianymo.html","old":"deschidere către natură divină","new":"deschidere către natura divină"},
{"ro":"set-the-world-on-fire-II.html","old":"fapte marunte","new":"fapte mărunte"},
{"ro":"set-the-world-on-fire-II.html","old":"prin însăși amestecul","new":"prin însuși amestecul"},
{"ro":"set-the-world-on-fire-II.html","old":"să concept un","new":"să concep un"},
{"ro":"set-the-world-on-fire-II.html","old":"Provocări pline argument","new":"Provocări pline de argument"},
{"ro":"set-the-world-on-fire-II.html","old":"care făcea cinste artei","new":"care făceau cinste artei"},
{"ro":"set-the-world-on-fire-II.html","old":"a cărei multiple corespondențe","new":"ale cărei multiple corespondențe"},
{"ro":"set-the-world-on-fire.html","old":"la voia întâmplări,","new":"la voia întâmplării,"},
{"ro":"forma-si-transformare.html","old":"ceea ce transmiti trebuie","new":"ceea ce transmiți trebuie"},
{"ro":"forma-si-transformare.html","old":"identități, transpusa în creație","new":"identități, transpusă în creație"},
{"ro":"forma-si-transformare.html","old":"să se poate identifica","new":"să se poată identifica"}
]
EOF
python -c "import json;print(len(json.load(open('corrections/O039/ro_fixes.json',encoding='utf-8'))))" && python ro_fix.py --batch corrections/O039/ro_fixes.json

# 2026-12-04T00:22:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n '28,200p' INSTRUCTIONS_RO.md

# 2026-12-04T00:23:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O039/ro_fixes_2.json <<'EOF'
[
{"ro":"stilizarea-din-a-doua-mana-in-cinematografie.html","old":"Cum se pot toate acestea în decor","new":"Cum se pot reda toate acestea în decor"},
{"ro":"stilizarea-din-a-doua-mana-in-cinematografie.html","old":"în genul lui Rerich","new":"în genul lui Rerih"},
{"ro":"pe-curand-eu-insumi.html","old":"să punem răul înaintea binelui","new":"să punem binele înaintea răului"},
{"ro":"self-leadership.html","old":"dubii legat cu justificarea","new":"dubii legat de justificarea"}
]
EOF
python ro_fix.py --batch corrections/O039/ro_fixes_2.json
