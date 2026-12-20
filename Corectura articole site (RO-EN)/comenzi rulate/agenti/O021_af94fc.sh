# 2026-12-03T12:04:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O021

# 2026-12-03T12:04:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do echo "=== $i"; python show_ro.py O021 $i; done

# 2026-12-03T12:04:42 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do echo "=== $i"; python show_ro.py O021 $i; done

# 2026-12-03T12:04:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10; do echo "=== $i"; python show_ro.py O021 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"

# 2026-12-03T12:05:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13 14 15; do echo "=== $i"; python show_ro.py O021 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/c.txt"

# 2026-12-03T12:05:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 16 17 18 19 20; do echo "=== $i"; python show_ro.py O021 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/d.txt"

# 2026-12-03T12:06:05 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O021" && cat > "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O021/ro_fixes.json" <<'EOF'
[
{"ro":"mana-lui-dumnezeu.html","old":"Așadar. o imagine artistică","new":"Așadar, o imagine artistică"},
{"ro":"mana-lui-dumnezeu.html","old":"opera lui Mesa Selimovic","new":"opera lui Meša Selimović"},
{"ro":"mana-lui-dumnezeu.html","old":"lucru cvasi-obisnuit","new":"lucru cvasi-obișnuit"},
{"ro":"mana-lui-dumnezeu.html","old":"descoperi adevarata identitate","new":"descoperi adevărata identitate"},
{"ro":"mana-lui-dumnezeu.html","old":"mereu în alta grădină","new":"mereu în altă grădină"},
{"ro":"hannibal-in-fata-portilor-romei.html","old":"“Aleph”renumitul","new":"“Aleph”, renumitul"},
{"ro":"hannibal-in-fata-portilor-romei.html","old":"să ne asumă responsabilitatea","new":"să ne asumăm responsabilitatea"},
{"ro":"hannibal-in-fata-portilor-romei.html","old":"Așadar. elementul primordial","new":"Așadar, elementul primordial"},
{"ro":"hannibal-in-fata-portilor-romei.html","old":"E vorba de acel un element salvator","new":"E vorba de acel element salvator"},
{"ro":"hannibal-in-fata-portilor-romei.html","old":"trăirea propriu zisă","new":"trăirea propriu-zisă"},
{"ro":"montajul-armonic-si-forma-superioara-a-polifoniei.html","old":"Ne aflam deci la","new":"Ne aflăm deci la"},
{"ro":"montajul-armonic-si-forma-superioara-a-polifoniei.html","old":"Editura Tineretului, 1966.</span></p>","new":"Editura Tineretului, 1966.</p>"},
{"ro":"montajul-armonic-in-cinematografie.html","old":"În secvența cetei din","new":"În secvența ceței din"},
{"ro":"montajul-armonic-in-cinematografie.html","old":"Editura Tineretului, 1966.</span></p>","new":"Editura Tineretului, 1966.</p>"},
{"ro":"rezonatorii-armonici.html","old":"Fontainebleau, Compiegne,","new":"Fontainebleau, Compiègne,"},
{"ro":"rezonatorii-armonici.html","old":"ar trebui sã accept","new":"ar trebui să accept"},
{"ro":"rezonatorii-armonici.html","old":"reacția de „Wow ! ”","new":"reacția de „Wow!”"},
{"ro":"rezonatorii-armonici.html","old":"ce scoți evidență","new":"ce scoți în evidență"},
{"ro":"rezonatorii-armonici.html","old":"unei viziuni trebuincioasă","new":"unei viziuni trebuincioase"},
{"ro":"dansul-armonios-al-influentei.html","old":"a cărei capacități mentale","new":"ale cărei capacități mentale"},
{"ro":"dansul-armonios-al-influentei.html","old":"unei puteri nemarginită","new":"unei puteri nemărginită"},
{"ro":"dansul-armonios-al-influentei.html","old":"un final potrivit care trebuie atins","new":"un final potrivit trebuie atins"},
{"ro":"dansul-armonios-al-influentei.html","old":"întreaga scara ascensională","new":"întreaga scară ascensională"},
{"ro":"dansul-armonios-al-influentei.html","old":"leadershipului trebuiesc căutate","new":"leadershipului trebuie căutate"},
{"ro":"dansul-armonios-al-influentei.html","old":"direcția anularii identității","new":"direcția anulării identității"},
{"ro":"dansul-armonios-al-influentei.html","old":"o pictură a cărei tonalități","new":"o pictură ale cărei tonalități"},
{"ro":"dansul-armonios-al-influentei.html","old":"tău, daca sunt dominate","new":"tău, dacă sunt dominate"},
{"ro":"dansul-armonios-al-influentei.html","old":"iar cealaltă îl urmează","new":"iar cealaltă o urmează"},
{"ro":"el-s-a-nascut-prea-devreme-pentru-contemporanii-sai.html","old":"în încercarea a te compara","new":"în încercarea de a te compara"},
{"ro":"el-s-a-nascut-prea-devreme-pentru-contemporanii-sai.html","old":"un rol singular în arta, nu numai","new":"un rol singular în artă, nu numai"},
{"ro":"el-s-a-nascut-prea-devreme-pentru-contemporanii-sai.html","old":"se implineste în Hristos","new":"se împlinește în Hristos"},
{"ro":"cel-ce-stie-sa-vada-isi-observa-bine-vederea.html","old":"care-mi fura atenția","new":"care-mi fură atenția"},
{"ro":"cel-ce-stie-sa-vada-isi-observa-bine-vederea.html","old":"ci doar coboara la orizont","new":"ci doar coboară la orizont"},
{"ro":"cel-ce-stie-sa-vada-isi-observa-bine-vederea.html","old":"înainte de ricoșa","new":"înainte de a ricoșa"},
{"ro":"cel-ce-stie-sa-vada-isi-observa-bine-vederea.html","old":"Însăși ochii au focusul","new":"Înșiși ochii au focusul"},
{"ro":"cel-ce-stie-sa-vada-isi-observa-bine-vederea.html","old":"pururea noua a lui Dumnezeu","new":"pururea nouă a lui Dumnezeu"},
{"ro":"cel-ce-stie-sa-vada-isi-observa-bine-vederea.html","old":"Dincolo de căpătul lumii","new":"Dincolo de capătul lumii"},
{"ro":"cel-ce-stie-sa-vada-isi-observa-bine-vederea.html","old":"subiectivă si semnificația","new":"subiectivă și semnificația"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil-II.html","old":"trăirile unei eveniment","new":"trăirile unui eveniment"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil-II.html","old":"decât cea știut adevărată","new":"decât cea știută adevărată"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil-II.html","old":"în puștiul cel mai","new":"în pustiul cel mai"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil-II.html","old":"este greu descifrezi","new":"este greu să descifrezi"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil-II.html","old":"marea ecuația a științei","new":"marea ecuație a științei"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil-II.html","old":"autoimpuse ce trebuiesc depășite","new":"autoimpuse ce trebuie depășite"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil.html","old":"era păstrat lungă perioadă","new":"era păstrat o lungă perioadă"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil.html","old":"este te înțelegi pe tine","new":"este să te înțelegi pe tine"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil.html","old":"eram rodul a unei furtuni","new":"eram rodul unei furtuni"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil.html","old":"printr-o o altă posibilă","new":"printr-o altă posibilă"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil.html","old":"se gândește pe sine\" ?","new":"se gândește pe sine\"?"},
{"ro":"hear-no-evil-see-no-evil-speak-no-evil.html","old":"în cazul descoperii elementelor","new":"în cazul descoperirii elementelor"},
{"ro":"heaven-can-wait.html","old":"sugerează întotdeauna imagini !","new":"sugerează întotdeauna imagini!"},
{"ro":"heaven-can-wait.html","old":"parametrii stilistici a unei","new":"parametrii stilistici ai unei"},
{"ro":"heaven-can-wait.html","old":"din care se pare nu mai pot","new":"din care se pare că nu mai pot"},
{"ro":"heaven-can-wait.html","old":"corzile sensibile ale inimi mele","new":"corzile sensibile ale inimii mele"},
{"ro":"heaven-can-wait.html","old":"părți sufletești sunt o succesiune","new":"părți sufletești este o succesiune"},
{"ro":"heaven-can-wait.html","old":"este experienta receptării","new":"este experiența receptării"},
{"ro":"heaven-can-wait.html","old":"ar trebuie să însemne","new":"ar trebui să însemne"},
{"ro":"heaven-can-wait.html","old":"creației mele desăvârșită prin muzică","new":"creației mele desăvârșite prin muzică"},
{"ro":"uite-primeste-acest-trandafir-de-dorul-unei-mangaieri.html","old":"Regatul trandafirul,","new":"Regatul trandafirului,"},
{"ro":"uite-primeste-acest-trandafir-de-dorul-unei-mangaieri.html","old":"în prim planul privitorului","new":"în prim-planul privitorului"},
{"ro":"uite-primeste-acest-trandafir-de-dorul-unei-mangaieri.html","old":"Din toate aceste, eu aleg","new":"Din toate acestea, eu aleg"},
{"ro":"uite-primeste-acest-trandafir-de-dorul-unei-mangaieri.html","old":"cine sunt cu adevăr contează","new":"cine sunt cu adevărat contează"},
{"ro":"aici-se-simte-mana-domnului.html","old":"că: “Boom” ! O altă","new":"că: “Boom”! O altă"},
{"ro":"aici-se-simte-mana-domnului.html","old":"resimte el puternica voința","new":"resimte el puternica voință"},
{"ro":"aici-se-simte-mana-domnului.html","old":"o crăpătură în zonă care","new":"o crăpătură în zona care"},
{"ro":"aici-se-simte-mana-domnului.html","old":"A înălță către","new":"A înălța către"},
{"ro":"aici-se-simte-mana-domnului.html","old":"ca și non-valoarea, au repercusiuni","new":"ca și non-valoarea, are repercusiuni"},
{"ro":"aici-se-simte-mana-domnului.html","old":"tace.</em> ” (lat.)","new":"tace.</em> (lat.)"},
{"ro":"vederea-ascunsa-isi-dezvaluie-secretele.html","old":"să-mi atingă sufletul și mă transpună","new":"să-mi atingă sufletul și să mă transpună"},
{"ro":"vederea-ascunsa-isi-dezvaluie-secretele.html","old":"acestei vieții întunecate","new":"acestei vieți întunecate"},
{"ro":"vederea-ascunsa-isi-dezvaluie-secretele.html","old":"Cu ochii atinși asupra","new":"Cu ochii ațintiți asupra"},
{"ro":"vederea-ascunsa-isi-dezvaluie-secretele.html","old":"mi-ă arătat","new":"mi-a arătat"},
{"ro":"vederea-ascunsa-isi-dezvaluie-secretele.html","old":"peisajului subacvativ","new":"peisajului subacvatic"},
{"ro":"maiestatea-sa-eisenstein-isi-pastreaza-maiestatea.html","old":"Regizorului rus Serghei Eisenstein","new":"Regizorul rus Serghei Eisenstein"},
{"ro":"maiestatea-sa-eisenstein-isi-pastreaza-maiestatea.html","old":"se număra Podovkin, Dovjenko, foștii sale elevi","new":"se numărau Pudovkin, Dovjenko, foștii săi elevi"},
{"ro":"maiestatea-sa-eisenstein-isi-pastreaza-maiestatea.html","old":"care mișca lumea","new":"care mișcă lumea"},
{"ro":"maiestatea-sa-eisenstein-isi-pastreaza-maiestatea.html","old":"care mișca doar ceea","new":"care mișcă doar ceea"},
{"ro":"maiestatea-sa-eisenstein-isi-pastreaza-maiestatea.html","old":"dacă conștientizam necesitatea","new":"dacă conștientizăm necesitatea"},
{"ro":"maiestatea-sa-eisenstein-isi-pastreaza-maiestatea.html","old":"ei înșiși ca sunt nedrepți","new":"ei înșiși că sunt nedrepți"},
{"ro":"maiestatea-sa-eisenstein-isi-pastreaza-maiestatea.html","old":"tot ceea există în realitate","new":"tot ceea ce există în realitate"},
{"ro":"hocus-pocus-preparatus.html","old":"fiindcă că ai fost","new":"fiindcă ai fost"},
{"ro":"hocus-pocus-preparatus.html","old":"caracterul general a unor","new":"caracterul general al unor"},
{"ro":"hocus-pocus-preparatus.html","old":"zicala din biblie: \"cine rabdă până la sfârșit vă fi","new":"zicala din Biblie: \"cine rabdă până la sfârșit va fi"},
{"ro":"hocus-pocus.html","old":"\"dispariții\" altfel încât","new":"\"dispariții\" astfel încât"},
{"ro":"hocus-pocus.html","old":"comparat cu un veritabil magician,</p>","new":"comparat cu un veritabil magician.</p>"}
]
EOF
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O021/ro_fixes.json

# 2026-12-03T19:23:08 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O021/ro_fixes_retry.json <<'EOF'
[{"ro":"dansul-armonios-al-influentei.html","old":"o putere nemarginită","new":"o putere nemărginită"}]
EOF
python ro_fix.py --batch corrections/O021/ro_fixes_retry.json && python - <<'EOF'
import json
p='corrections/O021/ro_fixes.json'
d=json.load(open(p,encoding='utf-8'))
bad=['reacția de „Wow ! ”','sugerează întotdeauna imagini !','că: “Boom” ! O altă','se gândește pe sine" ?','unei puteri nemarginită']
d=[e for e in d if e['old'] not in bad]
json.dump(d,open(p,'w',encoding='utf-8'),ensure_ascii=False,indent=0)
print(len(d))
EOF
