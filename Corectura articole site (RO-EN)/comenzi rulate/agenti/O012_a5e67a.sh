# 2026-12-03T12:02:01 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls -la corrections/O012/ 2>&1; cat corrections/O012/*.json 2>/dev/null; python show_ro.py O012

# 2026-12-03T12:02:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O012 && for i in 0 1 2 3 4 5 6; do python show_ro.py O012 $i; done

# 2026-12-03T12:02:24 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10 11 12 13; do python show_ro.py O012 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o12b.txt"; wc -c "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o12b.txt"

# 2026-12-03T12:02:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 14 15 16 17 18 19 20; do python show_ro.py O012 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/o12c.txt"

# 2026-12-03T12:03:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O012/ro_fixes.json <<'EOF'
[
{"ro":"negrul-devoreaza-tot-ce-e-colorat.html","old":"impresia inițiată este","new":"impresia inițială este"},
{"ro":"ochii-albastri-privesc-intens-misterul-si-profunzimea-lumii.html","old":"sau a unei analize atente","new":"sau al unei analize atente"},
{"ro":"ochii-albastri-privesc-intens-misterul-si-profunzimea-lumii.html","old":"expresiile ochilor și a privirii","new":"expresiile ochilor și ale privirii"},
{"ro":"prapastia-lui-boris-eltin.html","old":"Boris Elțân","new":"Boris Elțîn"},
{"ro":"prapastia-lui-boris-eltin.html","old":"ajungi la celalalt capăt","new":"ajungi la celălalt capăt"},
{"ro":"prapastia-lui-boris-eltin.html","old":"șansă de reușita","new":"șansă de reușită"},
{"ro":"nascut-a-doua-oara.html","old":"paricularitatilor","new":"particularităților"},
{"ro":"brand-leadership.html","old":"toate aceste insistente","new":"toate aceste insistențe"},
{"ro":"brand-leadership.html","old":"Aici verosimulul","new":"Aici verosimilul"},
{"ro":"brand-leadership.html","old":"ce se întâmpla pe scenă","new":"ce se întâmplă pe scenă"},
{"ro":"brand-leadership.html","old":"se reflectã în","new":"se reflectă în"},
{"ro":"brand-leadership.html","old":"proiect de lung metraj","new":"proiect de lungmetraj"},
{"ro":"brand-leadership.html","old":"evenimentelor traite","new":"evenimentelor trăite"},
{"ro":"brand-leadership.html","old":"Poti să scoți","new":"Poți să scoți"},
{"ro":"brand-leadership.html","old":"lansarea apetilului","new":"lansarea apetitului"},
{"ro":"brand-leadership.html","old":"în realitatea care o vrei tu","new":"în realitatea pe care o vrei tu"},
{"ro":"detasati-va-de-vechile-metode.html","old":"să te gândești și ne spui","new":"să te gândești și să ne spui"},
{"ro":"detasati-va-de-vechile-metode.html","old":"În stânga ta se afla un dosar","new":"În stânga ta se află un dosar"},
{"ro":"detasati-va-de-vechile-metode.html","old":"balonul de sticla incasabilă","new":"balonul de sticlă incasabilă"},
{"ro":"detasati-va-de-vechile-metode.html","old":"mentală te a te accepta","new":"mentală de a te accepta"},
{"ro":"detasati-va-de-vechile-metode.html","old":"ai aparitiei","new":"ai apariției"},
{"ro":"detasati-va-de-vechile-metode.html","old":"ce lider vrei sa devii","new":"ce lider vrei să devii"},
{"ro":"stralucirea-nestematei.html","old":"Caci o hotărâre","new":"Căci o hotărâre"},
{"ro":"stralucirea-nestematei.html","old":"cea mai cea mai grea","new":"cea mai grea"},
{"ro":"burning-in-the-skies-II.html","old":"make the fire rase","new":"make the fire rise"},
{"ro":"burning-in-the-skies-II.html","old":"în plim plan","new":"în prim plan"},
{"ro":"burning-in-the-skies-II.html","old":"un Sheakspeare","new":"un Shakespeare"},
{"ro":"burning-in-the-skies.html","old":"spatiului meu de creație","new":"spațiului meu de creație"},
{"ro":"burning-in-the-skies.html","old":"Ele îmi puneam","new":"Ele îmi puneau"},
{"ro":"burning-in-the-skies.html","old":"make the fire rase","new":"make the fire rise"},
{"ro":"burning-in-the-skies.html","old":"ar fi trebui mai întâi","new":"ar fi trebuit mai întâi"},
{"ro":"burning-in-the-skies.html","old":"ecourile batalilor inimii","new":"ecourile bătăilor inimii"},
{"ro":"burning-in-the-skies.html","old":"la atingerea rezultate optime","new":"la atingerea unor rezultate optime"},
{"ro":"burning-in-the-skies.html","old":"atunci când căutam să extragem","new":"atunci când căutăm să extragem"},
{"ro":"burning-in-the-skies.html","old":"versiune alternativă a gândiri desprinse","new":"versiune alternativă a gândirii desprinse"},
{"ro":"burning-in-the-skies.html","old":"Chiar dacă este înseamnă","new":"Chiar dacă asta înseamnă"},
{"ro":"burning-in-the-skies.html","old":"pe cat de puternică","new":"pe cât de puternică"},
{"ro":"dupa-toate-regulile-artei.html","old":"altcineva intr-un context","new":"altcineva într-un context"},
{"ro":"dupa-toate-regulile-artei.html","old":"un nou de tip de morală","new":"un nou tip de morală"},
{"ro":"dupa-toate-regulile-artei.html","old":"contracarând efectul celora emise","new":"contracarând efectul celor emise"},
{"ro":"dupa-toate-regulile-artei.html","old":"cu cat își juca","new":"cu cât își juca"},
{"ro":"dupa-toate-regulile-artei.html","old":"Atunci când însa simți","new":"Atunci când însă simți"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei-II.html","old":"scritorul român","new":"scriitorul român"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei-II.html","old":"(pantă rei =","new":"(panta rhei ="},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei-II.html","old":"Ești pregatit să pleci","new":"Ești pregătit să pleci"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei.html","old":"conștiinței tale de-și lărgi","new":"conștiinței tale de a-și lărgi"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei.html","old":"Care precedă, ca gândire","new":"Care preceda, ca gândire"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei.html","old":"de sute ani continuă","new":"de sute de ani continuă"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei.html","old":"prin însăși faptul","new":"prin însuși faptul"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei.html","old":"într-un cadrul de comuniune","new":"într-un cadru de comuniune"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei.html","old":"cu o elegantă desăvârșită","new":"cu o eleganță desăvârșită"},
{"ro":"chemare-la-lumea-nestiuta-a-stiintei.html","old":"sunt incapabil să se orienteze","new":"sunt incapabili să se orienteze"},
{"ro":"calor-mentis.html","old":"iar căldura vine, din energia","new":"iar căldura vine din energia"},
{"ro":"poate-clipa-sa-devina-eternitate-prin-forta-unui-gest-spontan.html","old":"nestearsa de intemperii","new":"neștearsă de intemperii"},
{"ro":"poti-conduce-fara-sa-fii-vizibil.html","old":"silenciosa.</em>Deșertul","new":"silenciosa.</em> Deșertul"},
{"ro":"poti-conduce-fara-sa-fii-vizibil.html","old":"căci desertul nu caută","new":"căci deșertul nu caută"},
{"ro":"poti-conduce-fara-sa-fii-vizibil.html","old":"Si astfel, scribul a scris in cartea sa de nisip tot ce a invatat din acest episod al vietii sale","new":"Și astfel, scribul a scris în cartea sa de nisip tot ce a învățat din acest episod al vieții sale"},
{"ro":"captiv-intre-datorie-si-dumnezeu.html","old":"numai Dumnezeu însăși","new":"numai Dumnezeu însuși"},
{"ro":"captiv-intre-datorie-si-dumnezeu.html","old":"unei gândiri axată pe","new":"unei gândiri axate pe"},
{"ro":"captiv-intre-datorie-si-dumnezeu.html","old":"rațional său emoțional","new":"rațional sau emoțional"},
{"ro":"carlys-song.html","old":"între care existau un continuum","new":"între care exista un continuum"},
{"ro":"carlys-song.html","old":"regulile stranii are teoriei","new":"regulile stranii ale teoriei"},
{"ro":"carlys-song.html","old":"n-ar fi putut curprinde nemărginirea clipei plină","new":"n-ar fi putut cuprinde nemărginirea clipei pline"},
{"ro":"purtatorii-de-informatie.html","old":"se poate se manifesta","new":"se poate manifesta"},
{"ro":"purtatorii-de-informatie.html","old":"sprijină întrega construcție","new":"sprijină întreaga construcție"},
{"ro":"purtatorii-de-informatie.html","old":"cu alți purtător de informație","new":"cu alți purtători de informație"},
{"ro":"purtatorii-de-informatie.html","old":"sub hazardul aglomerări aleatorii","new":"sub hazardul aglomerării aleatorii"},
{"ro":"purtatorii-de-informatie.html","old":"activitatea lor creație","new":"activitatea lor de creație"},
{"ro":"surprinde-mi-privirea-cu-o-parte-din-culoarea-cerului.html","old":"albastru-ciel, ca poartă în sine","new":"albastru-ciel, că poartă în sine"},
{"ro":"surprinde-mi-privirea-cu-o-parte-din-culoarea-cerului.html","old":"Bine remarca lui Viktor Lazarev","new":"Bine remarca Viktor Lazarev"},
{"ro":"certamen-triplicis.html","old":"Sublim, nu-i asa?","new":"Sublim, nu-i așa?"},
{"ro":"caracterul-favorizeaza-succesul.html","old":"de a face fața tuturor","new":"de a face față tuturor"},
{"ro":"caracterul-favorizeaza-succesul.html","old":"cazul lui Russel H. Conwell, a cărui convingeri","new":"cazul lui Russell H. Conwell, ale cărui convingeri"},
{"ro":"caracterul-favorizeaza-succesul.html","old":"orice modificarea propriei","new":"orice modificare a propriei"},
{"ro":"caracterul-favorizeaza-succesul.html","old":"majoritatea oamenilor a căror concepții","new":"majoritatea oamenilor ale căror concepții"},
{"ro":"caracterul-favorizeaza-succesul.html","old":"filozofii. puncte de vedere","new":"filozofii, puncte de vedere"},
{"ro":"caracterul-favorizeaza-succesul.html","old":"menținerea prelungită unei","new":"menținerea prelungită a unei"},
{"ro":"caracterul-favorizeaza-succesul.html","old":"Russel H. Conwell - Hectare","new":"Russell H. Conwell - Hectare"}
]
EOF
python ro_fix.py --batch corrections/O012/ro_fixes.json 2>&1 | grep -v -i "^ok" | tail -30

# 2026-12-03T12:03:38 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls corrections/O012/; python ro_fix.py --help 2>&1 | head -5

# 2026-12-03T12:03:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && head -33 ro_fix.py

# 2026-12-03T12:03:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,os
from pair import OUT
log=open(os.path.join(OUT,'ro_fixes.log'),encoding='utf-8').read().splitlines()
done=set((l.split('\t')[1],l.split('\t')[2]) for l in log if l.count('\t')>=4)
fx=json.load(open('corrections/O012/ro_fixes.json',encoding='utf-8'))
print(len(fx))
for x in fx:
  if (x['ro'],x['old']) not in done: print('NOT LOGGED',x['ro'],x['old'])
"

# 2026-12-03T12:03:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O012 4 | grep -o "lansarea ape[^ ]*"

# 2026-12-03T12:03:51 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
from pair import RO;import os,re
t=open(os.path.join(RO,'brand-leadership.html'),encoding='utf-8').read()
s=re.search(r'<!-- SASA-1 -->(.*?)<!-- SASA-2 -->',t,re.S).group(1)
i=s.find('apeti');print(repr(s[i-30:i+20]), s.count('apetilului'))
"

# 2026-12-03T12:03:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
from pair import RO;import os,re
t=open(os.path.join(RO,'brand-leadership.html'),encoding='utf-8').read()
s=re.search(r'<!-- SASA-1 -->(.*?)<!-- SASA-2 -->',t,re.S).group(1)
i=s.find('apeti');print(repr(s[i-30:i+20]), s.count('apetilului'))
"
