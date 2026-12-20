# 2026-12-03T07:04:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O003

# 2026-12-03T07:04:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O003 $i; done

# 2026-12-03T07:04:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5; do python show_ro.py O003 $i; done

# 2026-12-03T07:04:44 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 6 7 8; do python show_ro.py O003 $i; done

# 2026-12-03T07:04:57 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 9 10 11; do python show_ro.py O003 $i; done

# 2026-12-03T07:05:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 12 13 14; do python show_ro.py O003 $i; done

# 2026-12-03T07:05:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 15 16 17; do python show_ro.py O003 $i; done

# 2026-12-03T07:05:19 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 18 19 20; do python show_ro.py O003 $i; done

# 2026-12-03T07:06:05 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O003" && cat > "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O003/ro_fixes.json" <<'EOF'
[
{"ro":"o-prima-veriga-dintr-un-lant.html","old":"la un nou tip de experiența profesională","new":"la un nou tip de experiență profesională"},
{"ro":"o-prima-veriga-dintr-un-lant.html","old":"a acțiunii propulsivă derivată din","new":"a acțiunii propulsive derivate din"},
{"ro":"o-prima-veriga-dintr-un-lant.html","old":"acel prin pas spre","new":"acel prim pas spre"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"viitorului pozibil","new":"viitorului posibil"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"te ajuta să înțelegi mai ușor ce se întâmpla în interior","new":"te ajută să înțelegi mai ușor ce se întâmplă în interior"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"S-ar putea că reprezentarea","new":"S-ar putea ca reprezentarea"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"(a căror raport","new":"(al căror raport"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"printr-o comanda internă","new":"printr-o comandă internă"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"ce nu se poate fi cucerit","new":"ce nu poate fi cucerit"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"roluri mai multe sau puțin mature","new":"roluri mai mult sau mai puțin mature"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"care se revărsa asupra","new":"care se revarsă asupra"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"conforme cu aspecte vieții","new":"conforme cu aspectele vieții"},
{"ro":"un-prim-val-care-se-retrage-incetul-cu-incetul.html","old":"analize atente al întregului","new":"analize atente a întregului"},
{"ro":"o-inima-inghetata-risipita-in-neant.html","old":"sentiment pentru de ea","new":"sentiment pentru ea"},
{"ro":"o-inima-inghetata-risipita-in-neant.html","old":"pe care Ți-a întins-o","new":"pe care ți-a întins-o"},
{"ro":"o-inima-inghetata-risipita-in-neant.html","old":"imensa povara","new":"imensa povară"},
{"ro":"un-fond-de-maretie-pentru-evolutia-ta.html","old":"care vroia cu orice preț","new":"care voia cu orice preț"},
{"ro":"un-fond-de-maretie-pentru-evolutia-ta.html","old":"stime de sine echilibrată","new":"stime de sine echilibrate"},
{"ro":"un-bun-recrutor.html","old":"postului care urmează să-l ocupe","new":"postului pe care urmează să-l ocupe"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"evenimentelor îl angajaseră","new":"evenimentelor îl angajase"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"nu prevede nici o limită","new":"nu prevede nicio limită"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"refuzul de lua parte la un joc","new":"refuzul de a lua parte la un joc"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"conștiință care te apăra","new":"conștiință care te apără"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"tendința crescândă a tăia","new":"tendința crescândă de a tăia"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"de lua parte la un “jocul” tău","new":"de a lua parte la “jocul” tău"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"leadershipului și al caracteristicilor","new":"leadershipului și a caracteristicilor"},
{"ro":"un-graunte-de-nisip-in-nesfarsitul-desert-al-lumilor.html","old":"condiție deznadajduitoare","new":"condiție deznădăjduitoare"},
{"ro":"un-ideal-maret-inchinat-fiintei-umane.html","old":"meștesugar priceput","new":"meșteșugar priceput"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"ajuns sa ma intreb","new":"ajuns să mă întreb"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"caracter evenimential","new":"caracter evenimențial"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"pentru a reusi să-mi","new":"pentru a reuși să-mi"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"alt nivel de mă raporta","new":"alt nivel de a mă raporta"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"aventură neașteptată și îmbogățitoare","new":"aventură neașteptată și îmbogățitoare."},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"m-am dat seama","new":"mi-am dat seama"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"În romanul „Inelul lui Polycrates”","new":"În balada „Inelul lui Polycrates”"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"introspecții și al recunoașterii","new":"introspecții și a recunoașterii"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"să apreciem momentul prezent","new":"să apreciez momentul prezent"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"declar centru și stăpânul","new":"declar centrul și stăpânul"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"Înca îmi pun","new":"Încă îmi pun"},
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"mă reintorc","new":"mă reîntorc"},
{"ro":"un-pas-urias-spre-orizonturi-inguste.html","old":"se uita buimăcită","new":"se uită buimăcită"},
{"ro":"un-pas-urias-spre-orizonturi-inguste.html","old":"pe ală cu BMW-ul","new":"pe ăla cu BMW-ul"},
{"ro":"un-pas-urias-spre-orizonturi-inguste.html","old":"te ridici desupra propriilor","new":"te ridici deasupra propriilor"},
{"ro":"un-pas-urias-spre-orizonturi-inguste.html","old":"te ridici desupra ambiției","new":"te ridici deasupra ambiției"},
{"ro":"un-pas-urias-spre-orizonturi-inguste.html","old":"doar daca reușești","new":"doar dacă reușești"},
{"ro":"un-pas-urias-spre-orizonturi-inguste.html","old":"garanția ta spre performanța","new":"garanția ta spre performanță"},
{"ro":"un-pas-urias-spre-orizonturi-inguste.html","old":"din viață ta","new":"din viața ta"},
{"ro":"un-pas-urias-spre-orizonturi-inguste.html","old":"implicându-se in prezent","new":"implicându-se în prezent"},
{"ro":"o-pedeapsa-dreapta-pentru-carson-wells.html","old":"hazardulului","new":"hazardului"},
{"ro":"o-pedeapsa-dreapta-pentru-carson-wells.html","old":"Orgoliul sau hipertrofiat","new":"Orgoliul său hipertrofiat"},
{"ro":"o-pedeapsa-dreapta-pentru-carson-wells.html","old":"dragostea pentru viața i se revărsă","new":"dragostea pentru viață i se revarsă"},
{"ro":"o-pedeapsa-dreapta-pentru-carson-wells.html","old":"suferința accepta mai ușor","new":"suferința acceptă mai ușor"},
{"ro":"o-pedeapsa-dreapta-pentru-carson-wells.html","old":"acest instrumentul al formării","new":"acest instrument al formării"},
{"ro":"o-pedeapsa-dreapta-pentru-carson-wells.html","old":"te ajuta să te “redeștepți” înainte de te arunca","new":"te ajută să te “redeștepți” înainte de a te arunca"},
{"ro":"o-pedeapsa-dreapta-pentru-carson-wells.html","old":"Însă aceasta modalitate","new":"Însă această modalitate"},
{"ro":"o-pedeapsa-dreapta-pentru-carson-wells.html","old":"vieții care bazează pe trei","new":"vieții care se bazează pe trei"},
{"ro":"a-kind-of-magic-II.html","old":"Un verdict neclar în este dat","new":"Un verdict neclar este dat"},
{"ro":"a-kind-of-magic-II.html","old":"constrăngerile realității","new":"constrângerile realității"},
{"ro":"a-kind-of-magic-III.html","old":"devii substanța de contrast a unei individualități plină","new":"devii substanța de contrast a unei individualități pline"},
{"ro":"a-kind-of-magic-III.html","old":"răzvrătit, substanța de contrast a unei individualități plină","new":"răzvrătit, substanța de contrast a unei individualități pline"},
{"ro":"a-kind-of-magic-III.html","old":"It's a king of magic","new":"It's a kind of magic"},
{"ro":"a-kind-of-magic-III.html","old":"numit „Exil?","new":"numit „Exil”?"},
{"ro":"a-kind-of-magic-III.html","old":"numit „Exil, este","new":"numit „Exil”, este"},
{"ro":"a-kind-of-magic-III.html","old":"prin detașarea tot ce este material","new":"prin detașarea de tot ce este material"},
{"ro":"a-kind-of-magic-III.html","old":"exlusiviste","new":"exclusiviste"},
{"ro":"a-kind-of-magic-III.html","old":"ce trebuiesc puse în valoare","new":"ce trebuie puse în valoare"},
{"ro":"a-kind-of-magic-III.html","old":"creației a cărui alcătuire","new":"creației a cărei alcătuire"},
{"ro":"a-kind-of-magic.html","old":"Is a challenging the doors of time","new":"Is challenging the doors of time"},
{"ro":"a-kind-of-magic.html","old":"despre el că despre un magician","new":"despre el ca despre un magician"},
{"ro":"un-lider-cu-autoritate.html","old":"“antreneze” persoană cea mai potrivită","new":"“antreneze” persoana cea mai potrivită"},
{"ro":"un-lider-cu-autoritate.html","old":"pe punctul de a împotrivi deciziilor","new":"pe punctul de a se împotrivi deciziilor"},
{"ro":"un-lider-cu-autoritate.html","old":"se ghidează dupa formula","new":"se ghidează după formula"},
{"ro":"un-ecou-viu-in-sprijinul-lui-clarice.html","old":"la a căror auz","new":"la al căror auz"},
{"ro":"un-ecou-viu-in-sprijinul-lui-clarice.html","old":"coordonări și gestionari a gândurilor","new":"coordonări și gestionări a gândurilor"},
{"ro":"o-garantie-vie.html","old":"desertul e o femeie capricioasa","new":"deșertul e o femeie capricioasă"},
{"ro":"o-garantie-vie.html","old":"what îs going on","new":"what is going on"},
{"ro":"o-garantie-vie.html","old":"să se prăbușească încet, încet..","new":"să se prăbușească încet, încet..."},
{"ro":"un-miel-ratacit-in-adancul-intunericului-II.html","old":"Tremură, se clătină, se împiedică","new":"Tremură, se clatină, se împiedică"},
{"ro":"un-miel-ratacit-in-adancul-intunericului-II.html","old":"o puternică trăsătura de caracter","new":"o puternică trăsătură de caracter"},
{"ro":"un-miel-ratacit-in-adancul-intunericului-II.html","old":"atu al uei personalități","new":"atu al unei personalități"},
{"ro":"un-miel-ratacit-in-adancul-intunericului-II.html","old":"într-un cadrul plin de suspans","new":"într-un cadru plin de suspans"},
{"ro":"un-miel-ratacit-in-adancul-intunericului.html","old":"toate convingerie pe care le reprezinți, sensibilitatea sau confortul psihic și emotional","new":"toate convingerile pe care le reprezinți, sensibilitatea sau confortul psihic și emoțional"},
{"ro":"un-miel-ratacit-in-adancul-intunericului.html","old":"este similară cu a încerca","new":"este similar cu a încerca"},
{"ro":"un-miel-ratacit-in-adancul-intunericului.html","old":"prin însăși impactul lor","new":"prin însuși impactul lor"},
{"ro":"un-om-mai-putin-cunoscut.html","old":"marcată de tot soiuri de neajunsuri","new":"marcată de tot soiul de neajunsuri"},
{"ro":"un-om-mai-putin-cunoscut.html","old":"la ei însiși","new":"la ei înșiși"},
{"ro":"un-om-mai-putin-cunoscut.html","old":"situații mai puțin familiară sau confuză","new":"situații mai puțin familiare sau confuze"},
{"ro":"un-om-mai-putin-cunoscut.html","old":"opiniei emisă de ceilalți","new":"opiniei emise de ceilalți"}
]
EOF
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O003/ro_fixes.json 2>&1 | tail -40

# 2026-12-03T07:06:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O003/ro_fixes.json 2>&1 | grep -v ": OK" | head; 

# 2026-12-03T07:06:17 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O003 17 | grep -o "prăbușească[^<]*"; python show_ro.py O003 8 | grep -o "neașteptată și îmbogățitoare[^<]*"

# 2026-12-03T07:06:21 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O003/ro_fixes.json 2>&1 | grep -E "încet|îmbogățitoare|Polycrates"; grep -n "RO_DIR\|ro_dir\|def " ro_fix.py | head -20

# 2026-12-03T07:06:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,30p ro_fix.py

# 2026-12-03T07:06:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
from pair import RO; import os
for fn,k in [('un-ochi-sanatos-nu-si-uita-vederea-in-urma.html','îmbogățitoare'),('o-garantie-vie.html','prăbușească')]:
    t=open(os.path.join(RO,fn),encoding='utf-8').read(); i=t.find(k); print(repr(t[i:i+40]))
" | cat

# 2026-12-03T07:06:30 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
from pair import RO; import os
for fn,k in [('un-ochi-sanatos-nu-si-uita-vederea-in-urma.html','îmbogățitoare'),('o-garantie-vie.html','prăbușească')]:
    t=open(os.path.join(RO,fn),encoding='utf-8').read(); i=t.find(k); print(repr(t[i:i+40]))
"

# 2026-12-03T07:06:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O003/ro_fixes_extra.json <<'EOF'
[
{"ro":"un-ochi-sanatos-nu-si-uita-vederea-in-urma.html","old":"neașteptată și îmbogățitoare...</p>","new":"neașteptată și îmbogățitoare.</p>"},
{"ro":"o-garantie-vie.html","old":"încet, încet.....</p>","new":"încet, încet...</p>"}
]
EOF
python ro_fix.py --batch corrections/O003/ro_fixes_extra.json
PYTHONIOENCODING=utf-8 python -c "
from pair import RO; import os
for fn,k in [('un-ochi-sanatos-nu-si-uita-vederea-in-urma.html','îmbogățitoare'),('o-garantie-vie.html','prăbușească')]:
    t=open(os.path.join(RO,fn),encoding='utf-8').read(); i=t.find(k); print(repr(t[i:i+30]))
"

# 2026-12-03T07:06:39 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O003" && sed -i 's#"aventură neașteptată și îmbogățitoare","new":"aventură neașteptată și îmbogățitoare."#"aventură neașteptată și îmbogățitoare</p>","new":"aventură neașteptată și îmbogățitoare.</p>"#; s#"să se prăbușească încet, încet..","new":"să se prăbușească încet, încet..."#"să se prăbușească încet, încet..</p>","new":"să se prăbușească încet, încet...</p>"#' ro_fixes.json && cd .. && cd .. && python ro_fix.py --batch corrections/O003/ro_fixes.json | grep -v "found 0 times"
