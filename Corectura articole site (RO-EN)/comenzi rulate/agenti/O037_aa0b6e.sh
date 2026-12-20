# 2026-12-03T19:25:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O037

# 2026-12-03T19:25:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O037 $i; done

# 2026-12-03T19:25:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls; grep -o "century[^.]*" ../../*/quo-vadis.html 2>/dev/null | head; find /e/Carte/BB/17\ -\ Site\ Leadership -name "quo-vadis.html" 2>/dev/null | head

# 2026-12-03T19:25:46 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal 2022/en" && grep -o "[^.]*century[^.]*" quo-vadis.html; grep -c . ../../alte/corectura_pipeline/ro_fixes.log; grep -i "quo-vadis\|radio-ga" ../../alte/corectura_pipeline/ro_fixes.log | head

# 2026-12-03T19:25:52 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do python show_ro.py O037 $i; done

# 2026-12-03T19:26:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10 11; do python show_ro.py O037 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b2.txt"

# 2026-12-03T19:26:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 12 13 14 15 16; do python show_ro.py O037 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b3.txt"

# 2026-12-03T19:26:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 17 18 19 20; do python show_ro.py O037 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b4.txt"

# 2026-12-03T19:27:25 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O037" && cat > "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O037/ro_fixes.json" <<'EOF'
[
{"ro":"quo-vadis.html","old":"în ultima perioada de timp","new":"în ultima perioadă de timp"},
{"ro":"quo-vadis.html","old":"invenție revoluționara era","new":"invenție revoluționară era"},
{"ro":"quo-vadis.html","old":"i-a luat bord","new":"i-a luat la bord"},
{"ro":"quo-vadis.html","old":"povestirii, Robur, s-a adresat","new":"povestirii, Robur s-a adresat"},
{"ro":"quo-vadis.html","old":"Daca ar fi insistat","new":"Dacă ar fi insistat"},
{"ro":"quo-vadis.html","old":"nivelului său evoluție","new":"nivelului său de evoluție"},
{"ro":"quo-vadis.html","old":"ar trebuie să-și dezvolte","new":"ar trebui să-și dezvolte"},
{"ro":"radio-ga-ga.html","old":"to hymself","new":"to himself"},
{"ro":"radio-ga-ga.html","old":"sistemul de convingeri a unei lumi","new":"sistemul de convingeri al unei lumi"},
{"ro":"raza-de-lumina-din-imparatia-intunericului.html","old":"regimul ala nelegiuit","new":"regimul ăla nelegiuit"},
{"ro":"raza-de-lumina-din-imparatia-intunericului.html","old":"un reprezentând sârb","new":"un reprezentant sârb"},
{"ro":"raza-de-lumina-din-imparatia-intunericului.html","old":"un mesaj care menit","new":"un mesaj care era menit"},
{"ro":"raza-de-lumina-din-imparatia-intunericului.html","old":"de mii de Armeni","new":"de mii de armeni"},
{"ro":"raza-de-lumina-din-imparatia-intunericului.html","old":"unuia sau altuia, așa zis lider","new":"unuia sau altuia, așa-zis lider"},
{"ro":"raza-de-lumina-din-imparatia-intunericului.html","old":"făcând de încline balanța","new":"făcând să încline balanța"},
{"ro":"raza-de-lumina-din-imparatia-intunericului.html","old":"Cugetarea, Bucuresti","new":"Cugetarea, București"},
{"ro":"realitatea-si-dublura-ei-imaginara.html","old":"cu cine au de a face, construindu","new":"cu cine au de-a face, construindu"},
{"ro":"realitatea-si-dublura-ei-imaginara.html","old":"Era ca si cand aș fi facut parte","new":"Era ca și când aș fi făcut parte"},
{"ro":"realitatea-si-dublura-ei-imaginara.html","old":"le-ar fi putut asigura împlementarea","new":"le-ar fi putut asigura implementarea"},
{"ro":"realitatea-si-dublura-ei-imaginara.html","old":"scriitoarei Anne Hebert","new":"scriitoarei Anne Hébert"},
{"ro":"realitatea-si-dublura-ei-imaginara.html","old":"cu cine au de a face.","new":"cu cine au de-a face."},
{"ro":"leadershipul-receptiv.html","old":"propru-i subiect","new":"propriu-i subiect"},
{"ro":"leadershipul-receptiv.html","old":"depinde însăși progresul","new":"depinde însuși progresul"},
{"ro":"leadershipul-receptiv.html","old":"creează premizele","new":"creează premisele"},
{"ro":"leadershipul-receptiv.html","old":"reprezentări particulare a unor forme","new":"reprezentări particulare ale unor forme"},
{"ro":"leadershipul-receptiv.html","old":"\"tot ceea nu există","new":"\"tot ceea ce nu există"},
{"ro":"leadershipul-receptiv.html","old":"univers lingvistiv","new":"univers lingvistic"},
{"ro":"leadershipul-receptiv.html","old":"între orginea celestă","new":"între ordinea celestă"},
{"ro":"oglindiri-ale-adevarurilor-revelate-intr-un-singur-om.html","old":"1. Nicholas Flamel","new":"1. Nicolas Flamel"},
{"ro":"oglindiri-ale-adevarurilor-revelate-intr-un-singur-om.html","old":"nu mă aflu aici că scot","new":"nu mă aflu aici ca să scot"},
{"ro":"oglindiri-ale-adevarurilor-revelate-intr-un-singur-om.html","old":"Urmează-i pilda că să ajungi","new":"Urmează-i pilda ca să ajungi"},
{"ro":"reflectii-despre-leadership.html","old":"Întrebarea care a adresat-o","new":"Întrebarea pe care a adresat-o"},
{"ro":"amintiti-va-de-mine.html","old":"să viseze cu puțin cu ochii","new":"să viseze puțin cu ochii"},
{"ro":"aminteste-ti-cine-esti.html","old":"martor al situaților","new":"martor al situațiilor"},
{"ro":"aminteste-ti-cine-esti.html","old":"din perspectiva Întregul ei","new":"din perspectiva Întregului ei"},
{"ro":"aminteste-ti-cine-esti.html","old":"asupra a ceea te-a dus","new":"asupra a ceea ce te-a dus"},
{"ro":"renuntare-dincolo-de-creatie.html","old":"așa ceva...Groaznic","new":"așa ceva... Groaznic"},
{"ro":"renuntare-dincolo-de-creatie.html","old":"deseori...În situația","new":"deseori... În situația"},
{"ro":"renuntare-dincolo-de-creatie.html","old":"Însăși actul de creație","new":"Însuși actul de creație"},
{"ro":"renuntare-dincolo-de-creatie.html","old":"niciun pas un plus","new":"niciun pas în plus"},
{"ro":"renuntare-dincolo-de-creatie.html","old":"aduce în prim plan","new":"aduce în prim-plan"},
{"ro":"renuntare-dincolo-de-creatie.html","old":"o stare tensiune","new":"o stare de tensiune"},
{"ro":"pocaieste-te-si-mori.html","old":"cum capeți holeră","new":"cum capeți holera"},
{"ro":"pocaieste-te-si-mori.html","old":"ca și eu am săvârșit","new":"că și eu am săvârșit"},
{"ro":"pocaieste-te-si-mori.html","old":"poate fi investigată și interpretată","new":"poate fi investigat și interpretat"},
{"ro":"pocaieste-te-si-mori.html","old":"Un „tu însuți' care","new":"Un „tu însuți” care"},
{"ro":"pocaieste-te-si-mori.html","old":"mărturisiri cotinue","new":"mărturisiri continue"},
{"ro":"pocaieste-te-si-mori.html","old":"mizeria din jur te constrânge","new":"mizeria din jur te constrâng"},
{"ro":"return-to-innocence.html","old":"acest tip reversibilitate","new":"acest tip de reversibilitate"},
{"ro":"return-to-innocence.html","old":"în prim planul „Marii Opere”","new":"în prim-planul „Marii Opere”"},
{"ro":"return-to-innocence.html","old":"acea inocentă a Ego-ului","new":"acea inocență a Ego-ului"},
{"ro":"intoarce-te-la-tine.html","old":"cunoașteri abolute","new":"cunoașteri absolute"},
{"ro":"intoarce-te-la-tine.html","old":"matematicii mele existentiale","new":"matematicii mele existențiale"},
{"ro":"intoarce-te-la-tine.html","old":"unei conceptii limitate","new":"unei concepții limitate"},
{"ro":"intoarce-te-la-tine.html","old":"în aceea ce-ai fost","new":"în ceea ce-ai fost"},
{"ro":"revelari-a-lucrurilor-secrete-dusmanii-nostri-din-launtrul-nostru.html","old":"să ne alungăm călăi.","new":"să ne alungăm călăii."},
{"ro":"revelari-a-lucrurilor-secrete-dusmanii-nostri-din-launtrul-nostru.html","old":"pe drumul cunoașteri,","new":"pe drumul cunoașterii,"},
{"ro":"revelari-a-lucrurilor-secrete-dusmanii-nostri-din-launtrul-nostru.html","old":"Înțelepciunea costă în","new":"Înțelepciunea constă în"},
{"ro":"revelari-a-lucrurilor-secrete-dusmanii-nostri-din-launtrul-nostru.html","old":"* Nota: Rachet","new":"* Notă: Rachet"},
{"ro":"revelari-a-lucrurilor-secrete-dusmanii-nostri-din-launtrul-nostru.html","old":"Keops si conjuratia Ibisului","new":"Keops și conjurația Ibisului"},
{"ro":"rasplata-sau-pedeapsa-imi-primesc-destinul.html","old":"unei alte fețe ale vieții","new":"unei alte fețe a vieții"},
{"ro":"rasplata-sau-pedeapsa-imi-primesc-destinul.html","old":"aduce în prim plan","new":"aduce în prim-plan"},
{"ro":"rhythm-of-my-heart.html","old":"din însăși miezul","new":"din însuși miezul"},
{"ro":"rhythm-of-my-heart.html","old":"fervoarea unul suflet","new":"fervoarea unui suflet"},
{"ro":"rhythm-of-my-heart.html","old":"unui Bamby cu","new":"unui Bambi cu"},
{"ro":"rhythm-of-my-heart.html","old":"întrupare, reînarcare,","new":"întrupare, reîncarnare,"},
{"ro":"rhythm-of-my-heart.html","old":"arta în prim planul","new":"arta în prim-planul"},
{"ro":"rhythm-of-my-heart.html","old":"Rod Steward","new":"Rod Stewart"},
{"ro":"bogatule-regaseste-l-pe-cel-sarac.html","old":"pe Édmond Dantes","new":"pe Edmond Dantès"},
{"ro":"bogatule-regaseste-l-pe-cel-sarac.html","old":"important este te autoevaluezi","new":"important este să te autoevaluezi"},
{"ro":"bogatule-regaseste-l-pe-cel-sarac.html","old":"proba asupră","new":"proba aspră"}
]
EOF
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O037/ro_fixes.json 2>&1 | tail -30

# 2026-12-04T00:22:54 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O037/ro_fixes.json 2>&1 | head -45 | grep -v ": OK" ; sed -n '28,200p' INSTRUCTIONS_RO.md

# 2026-12-04T00:23:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O037/ro_fixes2.json <<'EOF'
[
{"ro":"rhythm-of-my-heart.html","old":"în care metafizicii l-ar numi","new":"în care metafizicienii l-ar numi"},
{"ro":"rhythm-of-my-heart.html","old":"dar nu mă vei putea înțelege","new":"dar nu mă veți putea înțelege"},
{"ro":"oglindiri-ale-adevarurilor-revelate-intr-un-singur-om.html","old":"fără să bată la vedere","new":"fără să bată la ochi"},
{"ro":"quo-vadis.html","old":"nivel de cunoștințe inferioare lui","new":"nivel de cunoștințe inferior lui"},
{"ro":"quo-vadis.html","old":"sfârșitul secolului al 18-lea","new":"sfârșitul secolului al 19-lea"},
{"ro":"reflectii-despre-leadership.html","old":"în credința și voința noastră atunci","new":"în credința și voința ta atunci"},
{"ro":"rasplata-sau-pedeapsa-imi-primesc-destinul.html","old":"Și, Da, aș muri","new":"Și, da, aș muri"},
{"ro":"leadershipul-receptiv.html","old":"modelul abstract al rețelei nu are","new":"modelul abstract al rețelei nu le are"},
{"ro":"intoarce-te-la-tine.html","old":"de la care nu poate urca mai mult","new":"de la care nu se poate urca mai mult"},
{"ro":"pocaieste-te-si-mori.html","old":"își merită răsplată","new":"își merită răsplata"}
]
EOF
python ro_fix.py --batch corrections/O037/ro_fixes2.json 2>&1 | tail -12
