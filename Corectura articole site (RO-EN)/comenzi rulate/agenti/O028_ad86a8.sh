# 2026-12-03T19:23:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O028

# 2026-12-03T19:23:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do echo "=== $i"; python show_ro.py O028 $i; done

# 2026-12-03T19:23:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6 7; do echo "=== $i"; python show_ro.py O028 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"

# 2026-12-03T19:23:51 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 8 9 10 11 12; do echo "=== $i"; python show_ro.py O028 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt"

# 2026-12-03T19:24:00 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 13 14 15 16; do echo "=== $i"; python show_ro.py O028 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/d.txt"

# 2026-12-03T19:24:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 17 18 19 20; do echo "=== $i"; python show_ro.py O028 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/e.txt"

# 2026-12-03T19:24:50 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O028" && cat > "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O028/ro_fixes.json" <<'EOF'
[
{"ro":"lumina-palida-a-apusului.html","old":"L-a întitulat","new":"L-a intitulat"},
{"ro":"lumina-palida-a-apusului.html","old":"perfecțiune pe care îl pot atinge?","new":"perfecțiune pe care îl poți atinge?"},
{"ro":"lumina-palida-a-apusului.html","old":"partenerul lui numărului unu","new":"partenerul lui numărul unu"},
{"ro":"lily-was-here.html","old":"Ori această voce universală","new":"Or această voce universală"},
{"ro":"lily-was-here.html","old":"și ceea te înalță la cer","new":"și ceea ce te înalță la cer"},
{"ro":"linie-si-culoare.html","old":"cruzimea chinuitoare a liniei smulsă","new":"cruzimea chinuitoare a liniei smulse"},
{"ro":"linie-si-culoare.html","old":"din jurul Tasco-ului","new":"din jurul Taxco-ului"},
{"ro":"asculta-ma-ca-si-cand-mi-ai-privi-sufletul.html","old":"fiindcă însăși ele se încăpățânează","new":"fiindcă înseși ele se încăpățânează"},
{"ro":"asculta-ma-inainte-sa-te-privesc.html","old":"bancnote de 5 ron și respectiv 1 ron","new":"bancnote de 5 RON și respectiv 1 RON"},
{"ro":"asculta-ma-inainte-sa-te-privesc.html","old":"\"a capella\"","new":"\"a cappella\""},
{"ro":"asculta-ti-vocea-pe-care-o-reflecta-ochii.html","old":"la acestă renunțare","new":"la această renunțare"},
{"ro":"asculta-ti-vocea-pe-care-o-reflecta-ochii.html","old":"Poți să rămai fidel","new":"Poți să rămâi fidel"},
{"ro":"littera-amissa.html","old":"numai datorita asprimii","new":"numai datorită asprimii"},
{"ro":"littera-lucis.html","old":"trădări planuite","new":"trădări plănuite"},
{"ro":"living-on-my-own-II.html","old":"însumi…Deprimat","new":"însumi… Deprimat"},
{"ro":"living-on-my-own-II.html","old":"izvorâte dintr-o dependentă periculoasă","new":"izvorâte dintr-o dependență periculoasă"},
{"ro":"living-on-my-own.html","old":"compozitorul Adrian Leverkuhn","new":"compozitorul Adrian Leverkühn"},
{"ro":"living-on-my-own.html","old":"suma tututor experiențelor","new":"suma tuturor experiențelor"},
{"ro":"living-on-my-own.html","old":"cu mențiunea ca ea încalcă","new":"cu mențiunea că ea încalcă"},
{"ro":"living-on-my-own.html","old":"Valorile care trebuiesc respectate","new":"Valorile care trebuie respectate"},
{"ro":"locus-qui-nos-Iam-manebat.html","old":"Mai mult decat atât","new":"Mai mult decât atât"},
{"ro":"priveste-ma-asa-cum-se-priveste-ochiul-pe-sine.html","old":"obiceiuri, gânduri, simțiți,","new":"obiceiuri, gânduri, simțiri,"},
{"ro":"priveste-ma-asa-cum-se-priveste-ochiul-pe-sine.html","old":"sunt aceiași ochii tăcuți","new":"sunt aceiași ochi tăcuți"},
{"ro":"priveste-ma-asa-cum-se-priveste-ochiul-pe-sine.html","old":"despre pictură” a lui Leonardo","new":"despre pictură” al lui Leonardo"},
{"ro":"priveste-ma-asa-cum-se-priveste-ochiul-pe-sine.html","old":"Și tot așa se întâmpla cu reflectările","new":"Și tot așa se întâmplă cu reflectările"},
{"ro":"priveste-ma-in-comparatie-cu-aspectul-unei-imagini-artistice.html","old":"Este și asta o forma de a face artă","new":"Este și asta o formă de a face artă"},
{"ro":"priveste-ma-in-comparatie-cu-aspectul-unei-imagini-artistice.html","old":"\"back în time\"","new":"\"back in time\""},
{"ro":"priveste-ma-in-comparatie-cu-aspectul-unei-imagini-artistice.html","old":"Limbajul marii îmi spune","new":"Limbajul mării îmi spune"},
{"ro":"priveste-ma-sincer-si-nu-te-preface-ca-nu-ma-vezi.html","old":"Îl întreabă Harun al-Rasid.","new":"Îl întreabă Harun al-Rașid."},
{"ro":"priveste-ma-sincer-si-nu-te-preface-ca-nu-ma-vezi.html","old":"plin de năjdejde","new":"plin de nădejde"},
{"ro":"priveste-ma-sincer-si-nu-te-preface-ca-nu-ma-vezi.html","old":"o operă artistică al cărui mesaj","new":"o operă artistică al cărei mesaj"},
{"ro":"priveste-ma-sincer-si-nu-te-preface-ca-nu-ma-vezi.html","old":"<em>Syrapher-Nupitho</em> s, sau","new":"<em>Syrapher-Nupitho</em>, sau"},
{"ro":"priveste-ma-bine-dar-fa-o-altfel.html","old":"însăși acest obiect tehnologic","new":"însuși acest obiect tehnologic"},
{"ro":"priveste-ma-bine-dar-fa-o-altfel.html","old":"acele nădejdii care","new":"acele nădejdi care"},
{"ro":"priveste-ma-bine-dar-fa-o-altfel.html","old":"mă privește cu aceeași ochi","new":"mă privește cu aceiași ochi"},
{"ro":"priveste-ma-bine-dar-fa-o-altfel.html","old":"mă închipuiesc dinainte","new":"mă închipui dinainte"},
{"ro":"priveste-ma-bine-dar-fa-o-altfel.html","old":"Iată că bicicletă, splendidă","new":"Iată că bicicleta, splendidă"},
{"ro":"priveste-ma-cu-ochii-inceputului-fara-sfarsit.html","old":"și strigaa, și strig, fără","new":"și striga, și striga, fără"},
{"ro":"priveste-ma-cu-ochii-inceputului-fara-sfarsit.html","old":"care este potențialului celorlalți","new":"care este potențialul celorlalți"},
{"ro":"priveste-ma-cu-ochii-inceputului-fara-sfarsit.html","old":"alte piese plină de imagini","new":"alte piese pline de imagini"},
{"ro":"priveste-ma-cu-ochii-inceputului-fara-sfarsit.html","old":"alt început...un început","new":"alt început... un început"},
{"ro":"priveste-ma-cu-ochii-cu-care-ma-priveste-dumnezeu.html","old":"personificată prin Appolo","new":"personificată prin Apollo"},
{"ro":"priveste-ma-cu-ochii-cu-care-ma-priveste-dumnezeu.html","old":"pictat de maeștrii celebri","new":"pictat de maeștri celebri"},
{"ro":"priveste-ma-cu-ochii-cu-care-ma-priveste-dumnezeu.html","old":"în a cărui sânge clocotea","new":"în al cărui sânge clocotea"},
{"ro":"priveste-ma-cu-ochii-cu-care-ma-priveste-dumnezeu.html","old":"\"A Kind Of Magic\" a lui Freddy Mercury","new":"\"A Kind Of Magic\" al lui Freddie Mercury"},
{"ro":"priveste-ma-cu-ochii-cu-care-ma-priveste-dumnezeu.html","old":"prisma imaginii formată din","new":"prisma imaginii formate din"},
{"ro":"priveste-ma-cu-ochii-cu-care-ma-priveste-dumnezeu.html","old":"Oare realității sau irealități?","new":"Oare realității sau irealității?"},
{"ro":"priveste-ma-cu-ochii-cu-care-ma-priveste-dumnezeu.html","old":"în ce se măsură reușește","new":"în ce măsură reușește"},
{"ro":"priveste-ma-cu-privirea-cu-care-te-urmaresc-eu.html","old":"îndepărtate față de punct static","new":"îndepărtate față de un punct static"},
{"ro":"priveste-ma-cu-privirea-cu-care-te-urmaresc-eu.html","old":"pentru a circula cu viteza, nici de a observa ceea ce se întâmpla în jur","new":"pentru a circula cu viteză, nici de a observa ceea ce se întâmplă în jur"},
{"ro":"priveste-ma-cu-privirea-cu-care-te-urmaresc-eu.html","old":"este însăși spațiul pe care","new":"este însuși spațiul pe care"},
{"ro":"priveste-ma-fara-sa-mi-uiti-privirea.html","old":"aceleiași realități destinată parcă","new":"aceleiași realități destinate parcă"},
{"ro":"priveste-ma-fara-sa-mi-uiti-privirea.html","old":"pe atât de profundă?</strong>","new":"pe atât de profundă?"},
{"ro":"priveste-ma-fara-sa-mi-uiti-privirea.html","old":"imortalizez un momentul sublim","new":"imortalizez un moment sublim"},
{"ro":"priveste-ma-fara-sa-mi-uiti-privirea.html","old":"\"no men's land\"","new":"\"no man's land\""},
{"ro":"priveste-ma-fara-sa-mi-uiti-privirea.html","old":"spirituală care transcede spațiul","new":"spirituală care transcende spațiul"}
]
EOF
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O028/ro_fixes.json
