# 2026-12-04T00:25:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O050

# 2026-12-04T00:25:12 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2 3; do python show_ro.py O050 $i; done

# 2026-12-04T00:25:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 4 5 6 7; do python show_ro.py O050 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b2.txt; for i in 8 9 10 11; do python show_ro.py O050 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b3.txt; for i in 12 13 14 15; do python show_ro.py O050 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b4.txt

# 2026-12-04T00:26:01 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O050 12 | head -3; python show_ro.py O050 | tail -5; ls corrections/O050 2>&1

# 2026-12-04T00:26:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 12 13 14 15; do python show_ro.py O050 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/O050_b4.txt

# 2026-12-04T00:26:53 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O050 && cat > corrections/O050/ro_fixes.json <<'EOF'
[
{"ro":"regizorul-si-magicianul.html","old":"prin însăși modul în care","new":"prin însuși modul în care"},
{"ro":"regizorul-si-magicianul.html","old":"a întregului “Omului”","new":"a întregului “Om”"},
{"ro":"regizorul-si-magicianul.html","old":"eternul ființei sale","new":"eternul ființei tale"},
{"ro":"regizorul-productiilor-stiintifice.html","old":"tema celui de al cincilea","new":"tema celui de-al cincilea"},
{"ro":"regizorul-productiilor-stiintifice.html","old":"ciuda tututor riscurilor","new":"ciuda tuturor riscurilor"},
{"ro":"regizorul-productiilor-stiintifice.html","old":"lucrurilor reale, etc</p>","new":"lucrurilor reale, etc.</p>"},
{"ro":"regizorul-productiilor-stiintifice.html","old":"repoziționare a creatiei","new":"repoziționare a creației"},
{"ro":"regizorul-productiilor-stiintifice.html","old":"de construcție viziunilor","new":"de construcție a viziunilor"},
{"ro":"amuzamentul-regizorului.html","old":"nu-i stânjenea de loc","new":"nu-i stânjenea deloc"},
{"ro":"amuzamentul-regizorului.html","old":"de ordin funcțional al omului","new":"de ordin funcțional ale omului"},
{"ro":"amuzamentul-regizorului.html","old":"a depăși o povocare","new":"a depăși o provocare"},
{"ro":"amuzamentul-regizorului.html","old":"pot reprezinta acele","new":"pot reprezenta acele"},
{"ro":"amuzamentul-regizorului.html","old":"într-o ambiantă plăcută","new":"într-o ambianță plăcută"},
{"ro":"regizorul-se-lupta-cu-materia-filmului-care-inca-nici-nu-s-a-nascut.html","old":"versuri de telegrame","new":"versouri de telegrame"},
{"ro":"regizorul-cu-20-de-capete.html","old":"de prin-planul în care","new":"de prim-planul în care"},
{"ro":"regizorul-cu-20-de-capete.html","old":"Prim planul care te validează","new":"Prim-planul care te validează"},
{"ro":"regizorul-cu-20-de-capete.html","old":"un tot a mai multor","new":"un tot al mai multor"},
{"ro":"regizorul-cu-20-de-capete.html","old":"simplă entitate gândire","new":"simplă entitate gânditoare"},
{"ro":"regizorul-cu-20-de-capete.html","old":"sau cand realizezi","new":"sau când realizezi"},
{"ro":"regizorul-cu-20-de-capete.html","old":"mai mult decat ceea ce","new":"mai mult decât ceea ce"},
{"ro":"interventia-regizorala.html","old":"cu aceasta turnare","new":"cu această turnare"},
{"ro":"interventia-regizorala.html","old":"o anumită greva istorică","new":"o anumită grevă istorică"},
{"ro":"interventia-regizorala.html","old":"regizorul le înserează","new":"regizorul le inserează"},
{"ro":"interventia-regizorala.html","old":"loc si realitatea","new":"loc și realitatea"},
{"ro":"interventia-regizorala.html","old":"prin intermediul un tablou","new":"prin intermediul unui tablou"},
{"ro":"departarea-din-ochii-care-cauta-apropierea.html","old":"aducând în prim plan","new":"aducând în prim-plan"},
{"ro":"orizonturile-distincte-ale-intelegerii-transformatoare.html","old":"a cărui aspecte","new":"ale cărui aspecte"},
{"ro":"orizonturile-distincte-ale-intelegerii-transformatoare.html","old":"călătoria lui Guliver","new":"călătoria lui Gulliver"},
{"ro":"orizonturile-distincte-ale-intelegerii-transformatoare.html","old":"de descoperire unor noi interpretări a realității","new":"de descoperire a unor noi interpretări ale realității"},
{"ro":"orizonturile-distincte-ale-intelegerii-transformatoare.html","old":"formare a abilitaților","new":"formare a abilităților"},
{"ro":"orizonturile-distincte-ale-intelegerii-transformatoare.html","old":"se sprijină o operație","new":"se sprijină pe o operație"},
{"ro":"orizonturile-distincte-ale-intelegerii-transformatoare.html","old":"context mai larg a percepțiilor","new":"context mai larg al percepțiilor"},
{"ro":"orizonturile-distincte-ale-intelegerii-transformatoare.html","old":"unei ficțiuni indicată","new":"unei ficțiuni indicate"},
{"ro":"orizonturile-distincte-ale-intelegerii-transformatoare.html","old":"construcție narativă,și","new":"construcție narativă, și"},
{"ro":"suflarea-divina-in-opera-umana.html","old":"Asa ștau lucrurile","new":"Așa stau lucrurile"},
{"ro":"suflarea-divina-in-opera-umana.html","old":"pretenții de mari geniu","new":"pretenții de mari genii"},
{"ro":"suflarea-divina-in-opera-umana.html","old":"deci trăieste-o","new":"deci trăiește-o"},
{"ro":"interpretul-divinului.html","old":"celebra sculptura a lui","new":"celebra sculptură a lui"},
{"ro":"interpretul-divinului.html","old":"asemenea artei plăsmuită","new":"asemenea artei plăsmuite"},
{"ro":"interpretul-divinului.html","old":"Dar pentru că \"opera\" ta să poată","new":"Dar pentru ca \"opera\" ta să poată"},
{"ro":"adn-ul-leadershipului.html","old":"în siguranță propriului tău sistem","new":"în siguranță propriul tău sistem"},
{"ro":"adn-ul-leadershipului.html","old":"centrul existenței tale","new":"centrul existenței sale"},
{"ro":"adn-ul-leadershipului.html","old":"singur te vei sabota singur","new":"singur te vei sabota"},
{"ro":"glasul-stapanitor-al-celor-vii.html","old":"ca timpul însăși","new":"ca timpul însuși"},
{"ro":"glasul-stapanitor-al-celor-vii.html","old":"strălucirea aurire","new":"strălucirea aurie"},
{"ro":"glasul-stapanitor-al-celor-vii.html","old":"îți găsești efectele","new":"își găsește efectele"},
{"ro":"glasul-stapanitor-al-celor-vii.html","old":"care orginaliza","new":"care originaliza"},
{"ro":"glasul-stapanitor-al-celor-vii.html","old":"lui Mesa Selimovic","new":"lui Meša Selimović"},
{"ro":"glasul-stapanitor-al-celor-vii.html","old":"tot ceea ți se întâmplă","new":"tot ceea ce ți se întâmplă"},
{"ro":"glasul-stapanitor-al-celor-vii.html","old":"însemnate ale leadershipul ","new":"însemnate ale leadershipului "},
{"ro":"dublul-unei-priviri-care-incearca-sa-se-vada-mai-bine-pe-sine.html","old":"puterea de conduce","new":"puterea de a conduce"},
{"ro":"dublul-unei-priviri-care-incearca-sa-se-vada-mai-bine-pe-sine.html","old":"mișcări scenică","new":"mișcări scenice"},
{"ro":"dublul-unei-priviri-care-incearca-sa-se-vada-mai-bine-pe-sine.html","old":"nici invibizil","new":"nici invizibil"},
{"ro":"dublul-unei-priviri-care-incearca-sa-se-vada-mai-bine-pe-sine.html","old":"În scenariu de film","new":"În scenariul de film"},
{"ro":"dublul-unei-priviri-care-incearca-sa-se-vada-mai-bine-pe-sine.html","old":"magaicianul","new":"magicianul"},
{"ro":"dublul-unei-priviri-care-incearca-sa-se-vada-mai-bine-pe-sine.html","old":"expresie artistică;. câștigându-și","new":"expresie artistică, câștigându-și"},
{"ro":"dublul-unei-priviri-care-incearca-sa-se-vada-mai-bine-pe-sine.html","old":"este atât de familiară artistului","new":"este atât de familiar artistului"},
{"ro":"dublul-unei-priviri-care-incearca-sa-se-vada-mai-bine-pe-sine.html","old":"scopul precis de a o notă","new":"scopul precis de a da o notă"},
{"ro":"vederea-dubla-a-ochilor-din-care-provine-inspiratia.html","old":"prezentului în care afli","new":"prezentului în care te afli"},
{"ro":"vederea-dubla-a-ochilor-din-care-provine-inspiratia.html","old":"din vastitatea de ei","new":"din vastitatea ei"},
{"ro":"vederea-dubla-a-ochilor-din-care-provine-inspiratia.html","old":"primele pagini al romanului","new":"primele pagini ale romanului"},
{"ro":"vederea-dubla-a-ochilor-din-care-provine-inspiratia.html","old":"cu mențiunea ca ceea ce","new":"cu mențiunea că ceea ce"},
{"ro":"vederea-dubla-a-ochilor-din-care-provine-inspiratia.html","old":"forța sugestiva","new":"forța sugestivă"},
{"ro":"principiul-indoielii.html","old":"va rămâne întotdeauna vii","new":"va rămâne întotdeauna viu"},
{"ro":"principiul-indoielii.html","old":"râdeau că ieșiți din minți","new":"râdeau ca ieșiți din minți"},
{"ro":"principiul-indoielii.html","old":"își spuneam în sinea lor","new":"își spuneau în sinea lor"},
{"ro":"principiul-indoielii.html","old":"chestion</strong>e<strong data-start=\"482\" data-end=\"502\">ze convingerile.","new":"chestioneze convingerile."},
{"ro":"principiul-indoielii.html","old":"unei batali ","new":"unei bătălii "}
]
EOF
python ro_fix.py --batch corrections/O050/ro_fixes.json 2>&1 | tail -30

# 2026-12-04T00:26:59 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O050/ro_fixes.json 2>&1 | grep -v ": OK" | head; grep -o "Mesa Selimovi[^ ]*\|Meša[^ ]*\|Meșa[^ ]*" ../../*/glasul-stapanitor-al-celor-vii.html 2>/dev/null | head; python show_ro.py O050 11 | grep -o "lui Me[^ ]* [^ ,]*"

# 2026-12-04T00:27:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O050/ro_fixes_retry.json <<'EOF'
[
{"ro":"glasul-stapanitor-al-celor-vii.html","old":"Mesa","new":"Meša"},
{"ro":"glasul-stapanitor-al-celor-vii.html","old":"Selimovic","new":"Selimović"}
]
EOF
python ro_fix.py --batch corrections/O050/ro_fixes_retry.json

# 2026-12-04T00:27:07 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && head -60 ro_fix.py; python show_ro.py O050 11 | grep -o "roman al lui.\{0,40\}" | od -c | head

# 2026-12-04T00:27:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import sys;sys.path.insert(0,'.');from pair import RO;import os
t=open(os.path.join(RO,'glasul-stapanitor-al-celor-vii.html'),encoding='utf-8').read();i=t.find('roman al lui');print(repr(t[i:i+60]));print(t.find('SASA-1'),t.find('SASA-2'),i)"

# 2026-12-04T00:27:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python -c "
import sys;sys.path.insert(0,'.');from pair import RO;import os
t=open(os.path.join(RO,'glasul-stapanitor-al-celor-vii.html'),encoding='utf-8').read();i=t.find('roman al lui');print(t[i:i+60])"; grep -i selimov ro_fixes.log | tail -3
