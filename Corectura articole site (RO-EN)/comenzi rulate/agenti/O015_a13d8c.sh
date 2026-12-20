# 2026-12-03T12:02:35 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O015

# 2026-12-03T12:02:37 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O015 $i; done

# 2026-12-03T12:02:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4; do python show_ro.py O015 $i; done

# 2026-12-03T12:02:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 5 6; do python show_ro.py O015 $i; done

# 2026-12-03T12:03:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8; do python show_ro.py O015 $i; done

# 2026-12-03T12:03:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 9 10 11 12; do python show_ro.py O015 $i; done

# 2026-12-03T12:03:20 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 13 14 15 16; do python show_ro.py O015 $i; done

# 2026-12-03T12:03:31 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls; grep -rl "do-you-have-leadership-skills.html" --include=*.py . | head; find /e -maxdepth 6 -name "do-you-have-leadership-skills.html" 2>/dev/null | head -3

# 2026-12-03T12:03:34 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal 2022/en/" && grep -o "simple participant[^.]*" do-you-have-leadership-skills.html; grep -o "Neither[^<]*\|bifurcat[^<]*" /dev/null

# 2026-12-03T12:03:36 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal 2022/en/" && grep -o "participant[^.]*" do-you-have-leadership-skills.html

# 2026-12-03T12:04:12 | 
mkdir -p "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O015" && cat > "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline/corrections/O015/ro_fixes.json" << 'EOF'
[
{"ro":"jurnalul-unei-calatorii-astrale.html","old":"noțiunii de kistch","new":"noțiunii de kitsch"},
{"ro":"jurnalul-unei-calatorii-astrale.html","old":"le însuflețește privirile artistului","new":"le însuflețesc privirile artistului"},
{"ro":"jurnalul-unei-calatorii-astrale.html","old":"o faci o faci în cazul","new":"o faci în cazul"},
{"ro":"jurnalul-unei-calatorii-astrale.html","old":"adânci ale gândiri ce invită","new":"adânci ale gândirii ce invită"},
{"ro":"jurnalul-unei-calatorii-astrale.html","old":"Artistul intotdeauna alege","new":"Artistul întotdeauna alege"},
{"ro":"dispari-pana-cand-doresti-sa-fii-gasit.html","old":"temelor și ambiguitățile multiple","new":"temelor și ambiguităților multiple"},
{"ro":"dispari-pana-cand-doresti-sa-fii-gasit.html","old":"erau dată de acea stare","new":"erau date de acea stare"},
{"ro":"dispari-pana-cand-doresti-sa-fii-gasit.html","old":"compromisului dintre intellectualism","new":"compromisului dintre intelectualism"},
{"ro":"dispari-pana-cand-doresti-sa-fii-gasit.html","old":"Singurul lucru authentic","new":"Singurul lucru autentic"},
{"ro":"dispari-pana-cand-doresti-sa-fii-gasit.html","old":"puterea de se implica","new":"puterea de a se implica"},
{"ro":"dispari-pana-cand-doresti-sa-fii-gasit.html","old":"Nu spunea Andre Breton","new":"Nu spunea André Breton"},
{"ro":"discipolul-si-maestrul.html","old":"de a te bucură mai presus","new":"de a te bucura mai presus"},
{"ro":"discipolul-si-maestrul.html","old":"ocolește de multe ori spațiu de expansiune","new":"ocolește de multe ori spațiul de expansiune"},
{"ro":"discipolul-si-maestrul.html","old":"mândria de a diferit","new":"mândria de a fi diferit"},
{"ro":"discipolul-si-maestrul.html","old":"Editura Tineretului, 1966.</span></p>","new":"Editura Tineretului, 1966.</p>"},
{"ro":"marturisiri-discrete-II.html","old":"presărate cu miljoace mărunte","new":"presărate cu mijloace mărunte"},
{"ro":"marturisiri-discrete-II.html","old":"Creația care precedă primul","new":"Creația care precede primul"},
{"ro":"marturisiri-discrete-II.html","old":"sunt aceeași care știu puțin","new":"sunt aceiași care știu puțin"},
{"ro":"marturisiri-discrete-II.html","old":"cum te privește oglindă atunci","new":"cum te privește oglinda atunci"},
{"ro":"marturisiri-discrete-II.html","old":"trebuie să prețuiește mult","new":"trebuie să prețuiești mult"},
{"ro":"marturisiri-discrete-II.html","old":"nu face nimic pt știință","new":"nu face nimic pentru știință"},
{"ro":"marturisiri-discrete-III.html","old":"presărate cu miljoace mărunte","new":"presărate cu mijloace mărunte"},
{"ro":"marturisiri-discrete-III.html","old":"științei de a devenit o artă","new":"științei de a deveni o artă"},
{"ro":"marturisiri-discrete-III.html","old":"prin ceea natura are","new":"prin ceea ce natura are"},
{"ro":"marturisiri-discrete-III.html","old":"de unde și fapul că","new":"de unde și faptul că"},
{"ro":"marturisiri-discrete-III.html","old":"unei Divnitati perpetue","new":"unei Divinități perpetue"},
{"ro":"marturisiri-discrete-III.html","old":"Metamorfozele vieți este","new":"Metamorfozele vieții este"},
{"ro":"marturisiri-discrete-III.html","old":"cercetătorul în față provocării","new":"cercetătorul în fața provocării"},
{"ro":"marturisiri-discrete-III.html","old":"cu adevărat intersați de","new":"cu adevărat interesați de"},
{"ro":"marturisiri-discrete-III.html","old":"până seara pregatesc totul","new":"până seara pregătesc totul"},
{"ro":"marturisiri-discrete-III.html","old":"izvoraste din felul in care iti construiesti increderea in ceea","new":"izvorăște din felul în care îți construiești încrederea în ceea"},
{"ro":"marturisiri-discrete-III.html","old":"nu a facut niciodată nimic pentru ștință","new":"nu a făcut niciodată nimic pentru știință"},
{"ro":"marturisiri-discrete-III.html","old":"pe Dumnezeu, cu adevarat.","new":"pe Dumnezeu, cu adevărat."},
{"ro":"marturisiri-discrete-III.html","old":"\"make belief \"","new":"\"make-believe\""},
{"ro":"marturisiri-discrete-IV.html","old":"presărate cu miljoace mărunte","new":"presărate cu mijloace mărunte"},
{"ro":"marturisiri-discrete-IV.html","old":"<p class=\"text_obisnuit2\">* </span>Progresul","new":"<p class=\"text_obisnuit\"><span class=\"text_obisnuit2\">* </span>Progresul"},
{"ro":"marturisiri-discrete-IV.html","old":"trăirilor că într-o purificare..","new":"trăirilor ca într-o purificare..."},
{"ro":"marturisiri-discrete-IV.html","old":"Cât de destept poate fi cineva încât să știe cum se distribuie deșteptaciunea, mai ales să cântărească deșertaciunea? A pune trei cuvinte în pagina nu inseamnă","new":"Cât de deștept poate fi cineva încât să știe cum se distribuie deșteptăciunea, mai ales să cântărească deșertăciunea? A pune trei cuvinte în pagină nu înseamnă"},
{"ro":"marturisiri-discrete-IV.html","old":"Universul îi vine ajutorul celui","new":"Universul vine în ajutorul celui"},
{"ro":"marturisiri-discrete-IV.html","old":"(Orice inaintare presupune un plus, o scriere pe sufletul nostru in exclusivitate, cu siguranta ca vom avea mereu curajul sa o facem...ramanerea in urma nu este o necesitate, desi unii o fac pentru ca asa inteleg ca trebuie...","new":"(Orice înaintare presupune un plus, o scriere pe sufletul nostru în exclusivitate, cu siguranță că vom avea mereu curajul să o facem...rămânerea în urmă nu este o necesitate, deși unii o fac pentru că așa înțeleg că trebuie..."},
{"ro":"marturisiri-discrete-V.html","old":"presărate cu miljoace mărunte","new":"presărate cu mijloace mărunte"},
{"ro":"marturisiri-discrete-V.html","old":"Totul este în miscare","new":"Totul este în mișcare"},
{"ro":"marturisiri-discrete-V.html","old":"vei înțelegere mai bine","new":"vei înțelege mai bine"},
{"ro":"marturisiri-discrete-V.html","old":"latura artistica a frumosului numai cu sufletul de sfant","new":"latura artistică a frumosului numai cu sufletul de sfânt"},
{"ro":"marturisiri-discrete-V.html","old":"ne încăpățânam să citim","new":"ne încăpățânăm să citim"},
{"ro":"marturisiri-discrete-V.html","old":"să pornim în cautatea lor","new":"să pornim în căutarea lor"},
{"ro":"marturisiri-discrete-V.html","old":"Egoismul este adevărată problemă","new":"Egoismul este adevărata problemă"},
{"ro":"marturisiri-discrete.html","old":"presărate cu miljoace mărunte","new":"presărate cu mijloace mărunte"},
{"ro":"marturisiri-discrete.html","old":"până în utima clipă","new":"până în ultima clipă"},
{"ro":"marturisiri-discrete.html","old":"plus un jocker în mânecă","new":"plus un joker în mânecă"},
{"ro":"marturisiri-discrete.html","old":"singur egal: Dumnezeu.Acesta este","new":"singur egal: Dumnezeu. Acesta este"},
{"ro":"marturisiri-discrete.html","old":"un om infumurat care face ceva, decat o armata intreaga de modesti","new":"un om înfumurat care face ceva, decât o armată întreagă de modești"},
{"ro":"marturisiri-discrete.html","old":"ce fel de om ești, bun rău,","new":"ce fel de om ești, bun, rău,"},
{"ro":"marturisiri-discrete.html","old":"știi să vezi; este să știi","new":"știi să vezi, este să știi"},
{"ro":"marturisiri-discrete.html","old":"îți intră în toate celule,","new":"îți intră în toate celulele,"},
{"ro":"marturisiri-discrete.html","old":"că unele aliniate nu pot","new":"că unele alineate nu pot"},
{"ro":"divano.html","old":"discreția de a înalța căptușeala","new":"discreția de a înălța căptușeala"},
{"ro":"divano.html","old":"întreaga mea experiențã de a sonda","new":"întreaga mea experiență de a sonda"},
{"ro":"diversitate-de-ganduri.html","old":"cu un premiul Nobel","new":"cu un premiu Nobel"},
{"ro":"diversitate-de-ganduri.html","old":"ai intrat în guiness book","new":"ai intrat în Guinness Book"},
{"ro":"diversitate-de-ganduri.html","old":"între credință și necredința.","new":"între credință și necredință."},
{"ro":"diversitate-de-ganduri.html","old":"de la el însuși ca totdeauna","new":"de la el însuși că totdeauna"},
{"ro":"diversitate-de-ganduri.html","old":"Poți te gândești la tine","new":"Poți să te gândești la tine"},
{"ro":"diversitate-de-ganduri.html","old":"Estte și ăsta","new":"Este și ăsta"},
{"ro":"divinitas-ultra-arbitrium.html","old":"Da fapt, Napoleon  urmărea","new":"De fapt, Napoleon urmărea"},
{"ro":"nu-va-dezamagiti-publicul.html","old":"unui om care se își pune","new":"unui om care își pune"},
{"ro":"nu-va-dezamagiti-publicul.html","old":"pentru care se trezești","new":"pentru care te trezești"},
{"ro":"nu-va-dezamagiti-publicul.html","old":"daca nu vrei sa îți pierzi","new":"dacă nu vrei să îți pierzi"},
{"ro":"nu-va-dezamagiti-publicul.html","old":"tot ceea ce ați promis","new":"tot ceea ce ai promis"},
{"ro":"aveti-aptitudini-de-lider.html","old":"este mai bine nu aspiri","new":"este mai bine să nu aspiri"},
{"ro":"aveti-aptitudini-de-lider.html","old":"un simplu participant pe scena lunii","new":"un simplu participant pe scena lumii"},
{"ro":"aveti-aptitudini-de-lider.html","old":"aptitudinile și competentele necesare","new":"aptitudinile și competențele necesare"},
{"ro":"stiti-sa-va-apropiati-de-oameni.html","old":"armata lui este inferior numerică celeilalte","new":"armata lui este inferioară numeric celeilalte"},
{"ro":"stiti-sa-va-apropiati-de-oameni.html","old":"propria lor persoana, și","new":"propria lor persoană, și"},
{"ro":"stiti-sa-va-apropiati-de-oameni.html","old":"dintre adaptatbilitate și","new":"dintre adaptabilitate și"},
{"ro":"stiti-sa-va-apropiati-de-oameni.html","old":"care anulează momentului prielnic","new":"care anulează momentul prielnic"},
{"ro":"stiti-sa-va-apropiati-de-oameni.html","old":"Este o mare diferența între","new":"Este o mare diferență între"},
{"ro":"stiti-sa-va-apropiati-de-oameni.html","old":"punct de plecare de apartenența","new":"punct de plecare apartenența"},
{"ro":"vezi-ceea-ce-nu-se-vede.html","old":"&#7778;i-a început cariera","new":"Și-a început cariera"},
{"ro":"vezi-ceea-ce-nu-se-vede.html","old":"asta a facut diferența","new":"asta a făcut diferența"},
{"ro":"vezi-ceea-ce-nu-se-vede.html","old":"Eu insumi am constatat","new":"Eu însumi am constatat"},
{"ro":"vezi-ceea-ce-nu-se-vede.html","old":"iluzie bine meștesugită","new":"iluzie bine meșteșugită"},
{"ro":"vezi-ceea-ce-nu-se-vede.html","old":"am învațat să joc","new":"am învățat să joc"},
{"ro":"vezi-ceea-ce-nu-se-vede.html","old":"regăsit fară egal","new":"regăsit fără egal"}
]
EOF
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O015/ro_fixes.json 2>&1 | grep -iv "^ok\|applied" | head -40

# 2026-12-03T12:04:19 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && tail -50 ro_fixes.log | grep -v ": OK" ; python ro_fix.py --batch corrections/O015/ro_fixes.json 2>&1 | grep -c "found 0"
