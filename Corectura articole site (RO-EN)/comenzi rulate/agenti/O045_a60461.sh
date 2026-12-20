# 2026-12-04T00:23:33 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O045

# 2026-12-04T00:23:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do echo "=== $i"; python show_ro.py O045 $i; done

# 2026-12-04T00:23:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5; do echo "=== $i"; python show_ro.py O045 $i; done

# 2026-12-04T00:23:51 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 6 7 8; do echo "=== $i"; python show_ro.py O045 $i; done

# 2026-12-04T00:23:58 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 9 10 11; do echo "=== $i"; python show_ro.py O045 $i; done

# 2026-12-04T00:24:05 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 12 13 14; do echo "=== $i"; python show_ro.py O045 $i; done

# 2026-12-04T00:24:15 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 15 16 17 18; do echo "=== $i"; python show_ro.py O045 $i; done

# 2026-12-04T00:24:56 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O045" && cat > "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O045/ro_fixes.json" <<'EOF'
[
{"ro":"efectul-de-autenticitate.html","old":"a fost nevoită să împrejurări să renunțe","new":"a fost nevoită de împrejurări să renunțe"},
{"ro":"efectul-de-autenticitate.html","old":"timpul se curgea","new":"timpul curgea"},
{"ro":"efectul-de-autenticitate.html","old":"inimă si mintea","new":"inimă și mintea"},
{"ro":"efectul-de-autenticitate.html","old":"ultimile minute","new":"ultimele minute"},
{"ro":"efectul-de-autenticitate.html","old":"unei realizari la care","new":"unei realizări la care"},
{"ro":"efectul-de-autenticitate.html","old":"cu izo-ul divinității","new":"cu izul divinității"},
{"ro":"autenticitatea-omului-care-se-gandeste-pe-sine.html","old":"tălmăciri Shakesperiene","new":"tălmăciri Shakespeariene"},
{"ro":"autenticitatea-omului-care-se-gandeste-pe-sine.html","old":"Marii Cunoașterii","new":"Marii Cunoașteri"},
{"ro":"autenticitatea-omului-care-se-gandeste-pe-sine.html","old":"tiparele de gândire a acelui individ","new":"tiparele de gândire ale acelui individ"},
{"ro":"autenticitatea-omului-care-se-gandeste-pe-sine.html","old":"mai frumoase decât a altora","new":"mai frumoase decât ale altora"},
{"ro":"functia-backtracking.html","old":"beneficiile oferite un sistem unic","new":"beneficiile oferite de un sistem unic"},
{"ro":"functia-backtracking.html","old":"s-ar manifestă într-un sistem","new":"s-ar manifesta într-un sistem"},
{"ro":"functia-backtracking.html","old":"Probabil aș fi pus în aceeași situație","new":"Probabil aș fi fost pus în aceeași situație"},
{"ro":"functia-backtracking.html","old":"de ceea ce crezi știi?","new":"de ceea ce crezi că știi?"},
{"ro":"functia-backtracking.html","old":"propriilor sale erorilor de decizie","new":"propriilor sale erori de decizie"},
{"ro":"functia-backtracking.html","old":"ca o confirmare curiozității","new":"ca o confirmare a curiozității"},
{"ro":"frumoasa-necunoscuta-isi-ascunde-tainele-sub-sapte-valuri.html","old":"ceea ai cu adevărat nevoie","new":"ceea ce ai cu adevărat nevoie"},
{"ro":"frumoasa-necunoscuta-isi-ascunde-tainele-sub-sapte-valuri.html","old":"Iar aici se merită să precizăm","new":"Iar aici merită să precizăm"},
{"ro":"frumoasa-necunoscuta-isi-ascunde-tainele-sub-sapte-valuri.html","old":"Editura Tineretului, 1966.</span>","new":"Editura Tineretului, 1966."},
{"ro":"gandacul.html","old":"de aceeasi subspecie","new":"de aceeași subspecie"},
{"ro":"gandacul.html","old":"ai putea să întri într-o","new":"ai putea să intri într-o"},
{"ro":"gandacul.html","old":"\"din afara - înăuntru\"","new":"\"din afară - înăuntru\""},
{"ro":"gandacul.html","old":"Adică ti se pun","new":"Adică ți se pun"},
{"ro":"gandacul.html","old":"pe tărămul agriculturii","new":"pe tărâmul agriculturii"},
{"ro":"gandacul.html","old":"dacă nu iți pui","new":"dacă nu îți pui"},
{"ro":"gandacul.html","old":"sunt numarul 1","new":"sunt numărul 1"},
{"ro":"cersetorul-care-da-de-pomana.html","old":"dintre un asigurator și un asigurat, din perspectiva","new":"dintre un asigurător și un asigurat, din perspectiva"},
{"ro":"cersetorul-care-da-de-pomana.html","old":"care te ajuta să evoluezi","new":"care te ajută să evoluezi"},
{"ro":"cersetorul-care-da-de-pomana.html","old":"dintre un asigurator și un asigurat, cuvenindu-se","new":"dintre un asigurător și un asigurat, cuvenindu-se"},
{"ro":"cersetorul-care-da-de-pomana.html","old":"Asiguratorul este sinonim","new":"Asigurătorul este sinonim"},
{"ro":"cersetorul-care-da-de-pomana.html","old":"o problemă de afectivitate decât de logică","new":"o problemă mai degrabă de afectivitate decât de logică"},
{"ro":"inceputul-oricarei-schimbari-este-prima-cauza.html","old":"momentelor de mai intensitate","new":"momentelor de mare intensitate"},
{"ro":"inceputul-oricarei-schimbari-este-prima-cauza.html","old":"palpita o dată cu inima","new":"palpita odată cu inima"},
{"ro":"inceputul-oricarei-schimbari-este-prima-cauza.html","old":"ființă grabită","new":"ființă grăbită"},
{"ro":"fiinta-a-carei-esenta-este-infinitul.html","old":"cele două punte de reper","new":"cele două puncte de reper"},
{"ro":"fiinta-a-carei-esenta-este-infinitul.html","old":"tot ceea este frumos","new":"tot ceea ce este frumos"},
{"ro":"fiinta-a-carei-esenta-este-infinitul.html","old":"El iși măsoară","new":"El își măsoară"},
{"ro":"fiinta-a-carei-esenta-este-infinitul.html","old":"fără să piezi nicio clipă","new":"fără să pierzi nicio clipă"},
{"ro":"marea-sarada.html","old":"pentru că influența ta să aibă efect","new":"pentru ca influența ta să aibă efect"},
{"ro":"marea-sarada.html","old":"acelei atitudinii","new":"acelei atitudini"},
{"ro":"marea-sarada.html","old":"cu tine însuti","new":"cu tine însuți"},
{"ro":"cobra-neagra.html","old":"Ceea ne face","new":"Ceea ce ne face"},
{"ro":"cobra-neagra.html","old":"propriei identității","new":"propriei identități"},
{"ro":"cobra-neagra.html","old":"le adăpostești tine","new":"le adăpostești în tine"},
{"ro":"cobra-neagra.html","old":"și a pentru avea convingerea","new":"și pentru a avea convingerea"},
{"ro":"perdeaua-neagra-a-unei-slabiciuni-ascunse.html","old":"beatitudinii asupra lumi.","new":"beatitudinii asupra lumii."},
{"ro":"perdeaua-neagra-a-unei-slabiciuni-ascunse.html","old":"Era vădit ca în acea clipă","new":"Era vădit că în acea clipă"},
{"ro":"perdeaua-neagra-a-unei-slabiciuni-ascunse.html","old":"în măsură realizezi?","new":"în măsură să realizezi?"},
{"ro":"perdeaua-neagra-a-unei-slabiciuni-ascunse.html","old":"explorarea propriul Eu","new":"explorarea propriului Eu"},
{"ro":"perdeaua-neagra-a-unei-slabiciuni-ascunse.html","old":"opera lui Saint Exupery","new":"opera lui Saint-Exupéry"},
{"ro":"secunda-neagra-din-timpul-trecator.html","old":"regele poloniei","new":"regele Poloniei"},
{"ro":"secunda-neagra-din-timpul-trecator.html","old":"aveau să cotribuie","new":"aveau să contribuie"},
{"ro":"secunda-neagra-din-timpul-trecator.html","old":"situației finainciare","new":"situației financiare"},
{"ro":"secunda-neagra-din-timpul-trecator.html","old":"succesul descoperiri sale","new":"succesul descoperirii sale"},
{"ro":"secunda-neagra-din-timpul-trecator.html","old":"La vârsta de 35 de ani, în 1719","new":"La vârsta de 37 de ani, în 1719"},
{"ro":"secunda-neagra-din-timpul-trecator.html","old":"Descoperile tale","new":"Descoperirile tale"},
{"ro":"cantecul-mierlei.html","old":"a unui „sine trunchiat”","new":"ale unui „sine trunchiat”"},
{"ro":"linistea-binecuvantata-dupa-febra-haotica.html","old":"I se tăie răsuflarea","new":"I se taie răsuflarea"},
{"ro":"linistea-binecuvantata-dupa-febra-haotica.html","old":"să iau in calcul","new":"să iau în calcul"},
{"ro":"linistea-binecuvantata-dupa-febra-haotica.html","old":"nu îi este împărășită","new":"nu îi este împărtășită"},
{"ro":"varful-rosu-de-sange-al-glontului-care-pune-punct.html","old":"care nu iți garantează","new":"care nu îți garantează"},
{"ro":"cartea-aflata-intre-borges-si-hauff-II.html","old":"Wilhelm Huaff","new":"Wilhelm Hauff"},
{"ro":"cartea-aflata-intre-borges-si-hauff-II.html","old":"search you own self","new":"search your own self"},
{"ro":"cartea-aflata-intre-borges-si-hauff-II.html","old":"m-am recunosc ca fiind","new":"m-am recunoscut ca fiind"},
{"ro":"cartea-aflata-intre-borges-si-hauff-II.html","old":"și ca însăși ideile lui Hauff","new":"și că înseși ideile lui Hauff"},
{"ro":"cartea-aflata-intre-borges-si-hauff.html","old":"Însăși faptul că eu","new":"Însuși faptul că eu"},
{"ro":"cartea-aflata-intre-borges-si-hauff.html","old":"o sumă de povesti","new":"o sumă de povești"},
{"ro":"cartea-aflata-intre-borges-si-hauff.html","old":"Cu timpul¸","new":"Cu timpul,"},
{"ro":"cartea-aflata-intre-borges-si-hauff.html","old":"nu pot cunoaste decât","new":"nu pot cunoaște decât"},
{"ro":"cartea-aflata-intre-borges-si-hauff.html","old":"lui Hauff și al lui Borges","new":"lui Hauff și ale lui Borges"},
{"ro":"cartea-aflata-intre-borges-si-hauff.html","old":"nisipurilor mișcătoare și a vântului","new":"nisipurilor mișcătoare și vântului"},
{"ro":"cartea-din-parc.html","old":"Alexandru, Vlahuta","new":"Alexandru Vlahuță"}
]
EOF
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O045/ro_fixes.json 2>&1 | tail -30

# 2026-12-04T00:25:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O045/ro_fixes.json 2>&1 | grep -v ": OK" | head; echo done

# 2026-12-04T00:25:11 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python - <<'EOF'
import json,subprocess
fx=json.load(open('corrections/O045/ro_fixes.json',encoding='utf-8'))
out=""
for i in range(19):
    out+=subprocess.run(['python','show_ro.py','O045',str(i)],capture_output=True).stdout.decode('utf-8','replace')
for f in fx:
    if f['new'] not in out or (f['old'] in out and f['old'] not in f['new']): print("CHECK",f)
print("verified")
EOF

# 2026-12-04T00:25:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && PYTHONIOENCODING=utf-8 python - <<'EOF'
import json,subprocess,os
env=dict(os.environ,PYTHONIOENCODING='utf-8')
fx=json.load(open('corrections/O045/ro_fixes.json',encoding='utf-8'))
out=""
for i in range(19):
    out+=subprocess.run(['python','show_ro.py','O045',str(i)],capture_output=True,env=env).stdout.decode('utf-8','replace')
for f in fx:
    if f['new'] not in out or (f['old'] in out and f['old'] not in f['new']): print("CHECK",f)
print("verified")
EOF

# 2026-12-04T00:25:26 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O045 1 | grep -o "nevoită .. împrejurări\|timpul curgea\|ultimele minute\|izul divinității"; python show_ro.py O045 18 | grep -o "Alexandru Vlahu.."; python show_ro.py O045 4 | grep -o "1966.*"

# 2026-12-04T00:25:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "RO_DIR\|ro_dir\|open(" ro_fix.py | head; grep -n "1966" -r --include=frumoasa-necunoscuta* "$(python -c "import ro_fix;print(getattr(ro_fix,'RO_DIR',''))" 2>/dev/null)" 2>/dev/null | head

# 2026-12-04T00:25:34 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,40p ro_fix.py

# 2026-12-04T00:25:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
from pair import OUT;import os;print(os.path.join(OUT,'ro_fixes.log'))" ; L=$(python -c "from pair import OUT;import os;print(os.path.join(OUT,'ro_fixes.log'))"); grep -c "" "$L"; grep -E "efectul-de-autenticitate|frumoasa-necunoscuta|cartea-din-parc" "$L" | tail -12

# 2026-12-04T00:25:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && R=$(python -c "from pair import RO;print(RO)"); grep -o "Notă:.\{0,120\}" "$R/frumoasa-necunoscuta-isi-ascunde-tainele-sub-sapte-valuri.html"; grep -c "Alexandru Vlahuță" "$R/cartea-din-parc.html"
