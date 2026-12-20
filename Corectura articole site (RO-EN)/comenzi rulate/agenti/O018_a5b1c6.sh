# 2026-12-03T12:04:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O018

# 2026-12-03T12:04:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do python show_ro.py O018 $i; done

# 2026-12-03T12:04:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6 7; do python show_ro.py O018 $i; done

# 2026-12-03T12:04:59 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 8 9 10; do python show_ro.py O018 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/a.txt"; for i in 11 12 13 14; do python show_ro.py O018 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"; for i in 15 16 17; do python show_ro.py O018 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt"; for i in 18 19 20 21; do python show_ro.py O018 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/d.txt"; echo ok

# 2026-12-03T12:05:19 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O018; python show_ro.py O018 11 | head -3; sed -n 1,60p show_ro.py

# 2026-12-03T12:05:23 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13; do python show_ro.py O018 $i; done

# 2026-12-03T12:05:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 14 15 16 17; do python show_ro.py O018 $i; done

# 2026-12-03T12:05:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 18 19 20 21; do python show_ro.py O018 $i; done > O018_tmp_view.txt; wc -c O018_tmp_view.txt

# 2026-12-03T19:23:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls corrections/O018 2>&1; rm -f O018_tmp_view.txt

# 2026-12-03T19:23:46 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O018 && cat > corrections/O018/ro_fixes.json <<'EOF'
[
{"ro":"chiar-daca-vezi-priveste-bine-ce-vezi.html","old":"absoarbă culorile și forme dincolo","new":"absoarbă culorile și formele dincolo"},
{"ro":"chiar-daca-vezi-priveste-bine-ce-vezi.html","old":"cuprinderea ei nesfârșita acea","new":"cuprinderea ei nesfârșită acea"},
{"ro":"evenimentele-creeaza-in-spectatori-emotii-prevazute.html","old":"iată cum razbate","new":"iată cum răzbate"},
{"ro":"evenimentele-creeaza-in-spectatori-emotii-prevazute.html","old":"Editura Tineretului, 1966.</span>","new":"Editura Tineretului, 1966."},
{"ro":"fiecare-vede-ceea-ce-vrea-sa-vada.html","old":"impresiile, incât să","new":"impresiile, încât să"},
{"ro":"fiecare-vede-ceea-ce-vrea-sa-vada.html","old":"tridimensionale ale televizoare erau ele însăși","new":"tridimensionale ale televizoarelor erau ele însele"},
{"ro":"fiecare-vede-ceea-ce-vrea-sa-vada.html","old":"cu imens potențiat de","new":"cu imens potențial de"},
{"ro":"orice-lucru-are-o-taina-a-lui-mai-expresiva.html","old":"este făcută bancă, de a-i dă forme","new":"este făcută banca, de a-i da forme"},
{"ro":"orice-lucru-are-o-taina-a-lui-mai-expresiva.html","old":"a fost afectat de prezența","new":"au fost afectate de prezența"},
{"ro":"orice-lucru-are-o-taina-a-lui-mai-expresiva.html","old":"este confecționat banca","new":"este confecționată banca"},
{"ro":"orice-lucru-are-o-taina-a-lui-mai-expresiva.html","old":"adevărul și indurarea","new":"adevărul și îndurarea"},
{"ro":"orice-lucru-are-o-taina-a-lui-mai-expresiva.html","old":"are atașată un sentiment","new":"are atașat un sentiment"},
{"ro":"orice-lucru-are-o-taina-a-lui-mai-expresiva.html","old":"Poți să-și înregistrezi","new":"Poți să-ți înregistrezi"},
{"ro":"orice-lucru-are-o-taina-a-lui-mai-expresiva.html","old":"o mică opere de artă","new":"o mică operă de artă"},
{"ro":"orice-lucru-are-o-taina-a-lui-mai-expresiva.html","old":"simțurilor și a imaginației","new":"simțurilor și ale imaginației"},
{"ro":"everything-is-coming-up-roses.html","old":"prin intermediul un simbol","new":"prin intermediul unui simbol"},
{"ro":"everything-is-coming-up-roses.html","old":"nevoita ta de a mă vedea","new":"nevoia ta de a mă vedea"},
{"ro":"everything-is-coming-up-roses.html","old":"Înalțimea unei imagini","new":"Înălțimea unei imagini"},
{"ro":"everything-is-coming-up-roses.html","old":"Ei, îi plăceau îndeosebi","new":"Ei îi plăceau îndeosebi"},
{"ro":"totul-este-in-ochiul-celui-care-priveste.html","old":"aproape pe atmosfera vacanței","new":"aproape de atmosfera vacanței"},
{"ro":"totul-este-in-ochiul-celui-care-priveste.html","old":"visători al căror vise","new":"visători ale căror vise"},
{"ro":"totul-este-in-ochiul-celui-care-priveste.html","old":"libere, nestanjenitoare","new":"libere, nestânjenitoare"},
{"ro":"totul-este-in-ochiul-celui-care-priveste.html","old":"manifestare prezentului (prin","new":"manifestare a prezentului (prin"},
{"ro":"perspective-evolutive-in-evaluarea-personalitatii-umane.html","old":"te modelează exlusiv","new":"te modelează exclusiv"},
{"ro":"perspective-evolutive-in-evaluarea-personalitatii-umane.html","old":"evaluare mai amplă a propriul tău","new":"evaluare mai amplă a propriului tău"},
{"ro":"excelenta-in-leadership.html","old":"Experimentatorul Saint-Claire Deville","new":"Experimentatorul Sainte-Claire Deville"},
{"ro":"excelenta-in-leadership.html","old":"sute de alții experimentatori","new":"sute de alți experimentatori"},
{"ro":"excelenta-in-leadership.html","old":"cercetător a lui Saint-Claire Deville","new":"cercetător a lui Sainte-Claire Deville"},
{"ro":"excelenta-in-leadership.html","old":"experienței că sursă","new":"experienței ca sursă"},
{"ro":"excelenta-in-leadership.html","old":"într-o pozitie de cercetător","new":"într-o poziție de cercetător"},
{"ro":"excelenta-in-leadership.html","old":"<em>Claire Deville era de temut","new":"<em>Sainte-Claire Deville era de temut"},
{"ro":"excelenta-in-leadership.html","old":"cadavrul lui Saint-Claire Deville","new":"cadavrul lui Sainte-Claire Deville"},
{"ro":"excelenta-in-leadership.html","old":"societăți în morală căreia","new":"societăți în morala căreia"},
{"ro":"excelenta-in-leadership.html","old":"de natură particular sau","new":"de natură particulară sau"},
{"ro":"excelenta-in-leadership.html","old":"demers onest de cautare","new":"demers onest de căutare"},
{"ro":"excelenta-in-leadership.html","old":"o viață plina de amărăciune","new":"o viață plină de amărăciune"},
{"ro":"excelenta-in-leadership.html","old":"această viață capăta conturul","new":"această viață căpăta conturul"},
{"ro":"excelenta-in-leadership.html","old":"super-market și entertaiment","new":"super-market și entertainment"},
{"ro":"excelenta-in-leadership.html","old":"în același horă","new":"în aceeași horă"},
{"ro":"excelenta-in-leadership.html","old":"prin însăși exemplul","new":"prin însuși exemplul"},
{"ro":"excelenta-in-leadership.html","old":"Nemurirea este ceea ce ramane in memoria lumii ca mostenire a unei cunoasteri experimentale profunde, dupa ce ti-ai dat consimtamantul ca mana unui destin istoric sa aleaga in locul tau pretul maretiei.","new":"Nemurirea este ceea ce rămâne în memoria lumii ca moștenire a unei cunoașteri experimentale profunde, după ce ți-ai dat consimțământul ca mâna unui destin istoric să aleagă în locul tău prețul măreției."},
{"ro":"excelenta-in-leadership.html","old":"ca să-ți pot duce știința","new":"ca să-ți poți duce știința"},
{"ro":"excelenta-in-leadership.html","old":"greutățile și competentele","new":"greutățile și competențele"},
{"ro":"excelenta-in-leadership.html","old":"tipul încercare-esec","new":"tipul încercare-eșec"},
{"ro":"excelenta-in-leadership.html","old":"printr-un sacrifiu de sine","new":"printr-un sacrificiu de sine"},
{"ro":"exceptional-leadership.html","old":"focul curat al sufletul său","new":"focul curat al sufletului său"},
{"ro":"exceptional-leadership.html","old":"față de capacitatea sale deosebite","new":"față de capacitățile sale deosebite"},
{"ro":"exceptional-leadership.html","old":"sentimentul puțintei de a","new":"sentimentul putinței de a"},
{"ro":"exceptional-leadership.html","old":"amintim de erou grec","new":"amintim de eroul grec"},
{"ro":"exceptional-leadership.html","old":"oferind acel un plus","new":"oferind acel plus"},
{"ro":"leadership-existential.html","old":"o opera de artă, un ecoul al","new":"o operă de artă, un ecou al"},
{"ro":"leadership-existential.html","old":"din calea un Austerlitz","new":"din calea unui Austerlitz"},
{"ro":"leadership-existential.html","old":"cu o singura conditie","new":"cu o singură condiție"},
{"ro":"leadership-existential.html","old":"unei ratiuni suprasolicitate","new":"unei rațiuni suprasolicitate"},
{"ro":"leadership-existential.html","old":"care te ajuta să devii","new":"care te ajută să devii"},
{"ro":"traieste-ma-prin-tine-ca-sa-te-traiesc-mereu-acelasi.html","old":"Însăși simțul purității","new":"Însuși simțul purității"},
{"ro":"traieste-ma-prin-tine-ca-sa-te-traiesc-mereu-acelasi.html","old":"Nu mă voi oprit aici","new":"Nu mă voi opri aici"},
{"ro":"traieste-ma-prin-tine-ca-sa-te-traiesc-mereu-acelasi.html","old":"ne-am pierdut simțului finalității","new":"ne-am pierdut simțul finalității"},
{"ro":"traieste-ma-prin-tine-ca-sa-te-traiesc-mereu-acelasi.html","old":"Premiza premizelor","new":"Premisa premiselor"},
{"ro":"trairea-credintei-varsata-intr-un-moment-astral.html","old":"este prevãzutã o trecere","new":"este prevăzută o trecere"},
{"ro":"trairea-credintei-varsata-intr-un-moment-astral.html","old":"singura mențiune ca încă","new":"singura mențiune că încă"},
{"ro":"explozia-in-arta.html","old":"atmosfera lui specială. plină","new":"atmosfera lui specială, plină"},
{"ro":"explozia-in-arta.html","old":"„Explozia”în artă","new":"„Explozia” în artă"},
{"ro":"explozia-in-arta.html","old":"unei presiunii psihologice","new":"unei presiuni psihologice"},
{"ro":"explozia-in-arta.html","old":"pe care simte ca o trăiește","new":"pe care simte că o trăiește"},
{"ro":"explozia-in-arta.html","old":"a cărei mijloace de constituire","new":"ale cărei mijloace de constituire"},
{"ro":"explozia-in-arta.html","old":"Secvența de cheie, reprezintă așadar,","new":"Secvența cheie reprezintă, așadar,"},
{"ro":"explozia-in-arta.html","old":"să depui eforul de","new":"să depui efortul de"},
{"ro":"extreme-tracking-II.html","old":"satisfacții intelectuală depline","new":"satisfacții intelectuale depline"},
{"ro":"extreme-tracking-II.html","old":"Mare grija !","new":"Mare grijă !"},
{"ro":"extreme-tracking-II.html","old":"ce ești în stare uiți despre tine","new":"ce ești în stare să uiți despre tine"},
{"ro":"extreme-tracking-II.html","old":"contrastele pe care omul ascunde","new":"contrastele pe care omul le ascunde"},
{"ro":"extreme-tracking.html","old":"eligibilitate fixat resorturile performanței","new":"eligibilitate fixat de resorturile performanței"},
{"ro":"extreme-tracking.html","old":"pe de altă pare încearcă","new":"pe de altă parte încearcă"},
{"ro":"extreme-in-leadership-hannibal-si-cota-roscovanul.html","old":"Nici măcar nu se putea retrage","new":"Nici măcar nu se puteau retrage"},
{"ro":"extreme-in-leadership-hannibal-si-cota-roscovanul.html","old":"inclusiv anume excese","new":"inclusiv anumite excese"},
{"ro":"extreme-in-leadership-hannibal-si-cota-roscovanul.html","old":"Hannibal, s-a oprit la porțile","new":"Hannibal s-a oprit la porțile"},
{"ro":"extreme-in-leadership-hannibal-si-cota-roscovanul.html","old":"aleargă cu viteza sporită","new":"aleargă cu viteză sporită"},
{"ro":"extreme-in-leadership-hannibal-si-cota-roscovanul.html","old":"prima oare mă gândesc","new":"prima oară mă gândesc"},
{"ro":"ochii-deprinsi-cu-vederea-celor-nevazute.html","old":"nimic deosebit de față de","new":"nimic deosebit față de"},
{"ro":"ochii-deprinsi-cu-vederea-celor-nevazute.html","old":"ce trebuiesc bine coordonate","new":"ce trebuie bine coordonate"},
{"ro":"ochii-deprinsi-cu-vederea-celor-nevazute.html","old":"ar putea sa reiasă","new":"ar putea să reiasă"},
{"ro":"ochii-deprinsi-cu-vederea-celor-nevazute.html","old":"individului. conceptia despre sine","new":"individului, concepția despre sine"},
{"ro":"ochii-deprinsi-cu-vederea-celor-nevazute.html","old":"încrederea in sine","new":"încrederea în sine"},
{"ro":"ochii-deprinsi-cu-vederea-celor-nevazute.html","old":"eroul Papilion","new":"eroul Papillon"},
{"ro":"ochii-deprinsi-cu-vederea-celor-nevazute.html","old":"propriei sale judecați","new":"propriei sale judecăți"},
{"ro":"ochii-modeleaza-perceptia-subiectiva.html","old":"pictorului care transcede","new":"pictorului care transcende"},
{"ro":"ochii-modeleaza-perceptia-subiectiva.html","old":"sinistru, șerpuit delicios","new":"sinistru, șerpuit, delicios"},
{"ro":"ochii-care-isi-largesc-privirea-inspre-intruparile-divinului.html","old":"cu o devoțiunea aparte","new":"cu o devoțiune aparte"},
{"ro":"ochii-care-isi-largesc-privirea-inspre-intruparile-divinului.html","old":"preoți Egipteni","new":"preoți egipteni"},
{"ro":"ochii-care-isi-largesc-privirea-inspre-intruparile-divinului.html","old":"dar așa trebuie să fie așa,","new":"dar așa trebuie să fie,"},
{"ro":"ochii-care-isi-largesc-privirea-inspre-intruparile-divinului.html","old":"artei mele, adevărată vrajă","new":"artei mele, adevărata vrajă"},
{"ro":"ochii-care-isi-largesc-privirea-inspre-intruparile-divinului.html","old":"sunt aceeași ochi","new":"sunt aceiași ochi"}
]
EOF
python ro_fix.py --batch corrections/O018/ro_fixes.json 2>&1 | tail -40

# 2026-12-03T19:23:57 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O018/ro_fixes.json 2>&1 | grep -v ": OK" | head; echo ---; python ro_fix.py --batch corrections/O018/ro_fixes.json 2>&1 | grep -c ": OK"
