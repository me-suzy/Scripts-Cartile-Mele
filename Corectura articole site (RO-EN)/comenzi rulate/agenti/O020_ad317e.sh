# 2026-12-03T12:04:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O020

# 2026-12-03T12:04:31 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 0 1 2; do python show_ro.py O020 $i; done

# 2026-12-03T12:04:40 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do python show_ro.py O020 $i; done

# 2026-12-03T12:04:55 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10 11; do python show_ro.py O020 $i; done > "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"; wc -c "C:/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt"

# 2026-12-03T12:05:00 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9; do python show_ro.py O020 $i; done

# 2026-12-03T12:05:06 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 10 11 12; do python show_ro.py O020 $i; done

# 2026-12-03T12:05:13 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 13 14 15; do python show_ro.py O020 $i; done

# 2026-12-03T12:05:22 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 16 17 18; do python show_ro.py O020 $i; done

# 2026-12-03T12:05:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 19 20; do python show_ro.py O020 $i; done

# 2026-12-03T12:05:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls; grep -rl "Guilane" --include=*.html .. 2>/dev/null | head; 

# 2026-12-03T12:05:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "html\|path\|DIR" show_ro.py | head -20

# 2026-12-03T12:05:45 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && grep -n "ro_path\|en_path\|\.html" ro_fix.py | head; python -c "import json;b=json.load(open('batches/O020.json',encoding='utf-8'));print(type(b), list(b[0].keys()) if isinstance(b,list) else list(b.keys()))"

# 2026-12-03T12:05:47 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && sed -n 1,25p ro_fix.py

# 2026-12-03T12:05:50 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
from pair import *
import os,re
for f in ['good-communication-depends-on-the-art-of-listening.html','game-of-two-words.html']:
  import glob
  for d in [v for k,v in globals().items() if isinstance(v,str) and os.path.isdir(v)]:
    p=os.path.join(d,f)
    if os.path.exists(p):
      t=open(p,encoding='utf-8',errors='replace').read()
      for w in ['Guilane','electoral','338','365']:
        for m in re.finditer(w,t): print(f,t[max(0,m.start()-150):m.start()+100].replace('\n',' '));break
"

# 2026-12-03T12:06:25 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O020 && cat > corrections/O020/ro_fixes.json <<'EOF'
[
{"ro":"de-la-simplu-la-complex-si-inapoi.html","old":"părți din adevăr a fost modificat și pus","new":"părți din adevăr au fost modificate și puse"},
{"ro":"de-la-simplu-la-complex-si-inapoi.html","old":"nu se lăsa furat de ele","new":"nu se lasă furat de ele"},
{"ro":"din-adanc-in-adancul-fiintei-tale.html","old":"de acord cu el...În calitate","new":"de acord cu el... În calitate"},
{"ro":"din-adanc-in-adancul-fiintei-tale.html","old":"fusese de-acord cu fuziunea","new":"fusese de acord cu fuziunea"},
{"ro":"din-adanc-in-adancul-fiintei-tale.html","old":"în avanjatul său","new":"în avantajul său"},
{"ro":"din-adanc-in-adancul-fiintei-tale.html","old":"buruienile trebuiesc smulse","new":"buruienile trebuie smulse"},
{"ro":"din-ce-adevaruri-vine-soapta.html","old":"forța implacabila a unui","new":"forța implacabilă a unui"},
{"ro":"din-ce-adevaruri-vine-soapta.html","old":"tainele sufletul omenesc","new":"tainele sufletului omenesc"},
{"ro":"din-ce-adevaruri-vine-soapta.html","old":"în funcție experiențele sale","new":"în funcție de experiențele sale"},
{"ro":"din-ce-adevaruri-vine-soapta.html","old":"le înălță până la simbol","new":"le înalță până la simbol"},
{"ro":"din-ce-adevaruri-vine-soapta.html","old":"ceva potrivmic firescului","new":"ceva potrivnic firescului"},
{"ro":"in-gol-se-ascunde-plinul.html","old":"într-un contex de tipul","new":"într-un context de tipul"},
{"ro":"in-gol-se-ascunde-plinul.html","old":"când toți lideri ajung","new":"când toți liderii ajung"},
{"ro":"jocul-celor-doua-cuvinte.html","old":"adversarului are au dus","new":"adversarului care au dus"},
{"ro":"jocul-celor-doua-cuvinte.html","old":"veteranul McCain.” <span","new":"veteranul McCain. <span"},
{"ro":"poarta-celor-doua-taramuri.html","old":"adâncul propriei ființei","new":"adâncul propriei ființe"},
{"ro":"poarta-celor-doua-taramuri.html","old":"<em>Buna seara Chicago.","new":"<em>Bună seara Chicago."},
{"ro":"poarta-celor-doua-taramuri.html","old":"dependență de trebuie existe","new":"dependență trebuie să existe"},
{"ro":"poarta-celor-doua-taramuri.html","old":"plecate de la concepție greșite","new":"plecate de la concepții greșite"},
{"ro":"poarta-celor-doua-taramuri.html","old":"ci doar redundante de comunicare","new":"ci doar redundanțe de comunicare"},
{"ro":"poarta-celor-doua-taramuri.html","old":"dorințele si credințele lor","new":"dorințele și credințele lor"},
{"ro":"poarta-celor-doua-taramuri.html","old":"Iți reglezi în așa fel","new":"Îți reglezi în așa fel"},
{"ro":"priveste-ma-fara-sa-ti-fortezi-vederea.html","old":"în mod necesar transformat în altceva","new":"în mod necesar transformată în altceva"},
{"ro":"priveste-ma-fara-sa-ti-fortezi-vederea.html","old":"cu acela a lui Thales","new":"cu acela al lui Thales"},
{"ro":"implicati-va-cu-pasiune.html","old":"acel dinamism si optimism","new":"acel dinamism și optimism"},
{"ro":"implicati-va-cu-pasiune.html","old":"este direct legat de ideea","new":"este direct legată de ideea"},
{"ro":"implicati-va-cu-pasiune.html","old":"intermediul uner forțe","new":"intermediul unei forțe"},
{"ro":"implicati-va-cu-pasiune.html","old":"Cel fel idei îmbogățesc","new":"Ce fel de idei îmbogățesc"},
{"ro":"implicati-va-cu-pasiune.html","old":"este ca si cum ai concepe","new":"este ca și cum ai concepe"},
{"ro":"implicati-va-cu-pasiune.html","old":"echipa cu multa pasiune","new":"echipa cu multă pasiune"},
{"ro":"implicati-va-cu-pasiune.html","old":"nu simt că joaca doar","new":"nu simt că joacă doar"},
{"ro":"implicati-va-cu-pasiune.html","old":"face ca o echipa de fotbal","new":"face ca o echipă de fotbal"},
{"ro":"implicati-va-cu-pasiune.html","old":"unei echipe si dorești","new":"unei echipe și dorești"},
{"ro":"implicati-va-cu-pasiune.html","old":"reda-le oamenilor","new":"redă-le oamenilor"},
{"ro":"implicati-va-cu-pasiune.html","old":"Fa tot ce poți","new":"Fă tot ce poți"},
{"ro":"fetito-esti-regina-frantei.html","old":"nu vorbea că să nu plângă","new":"nu vorbea ca să nu plângă"},
{"ro":"fetito-esti-regina-frantei.html","old":"care sugereaza un","new":"care sugerează un"},
{"ro":"fetito-esti-regina-frantei.html","old":"influență asupra lumi,","new":"influență asupra lumii,"},
{"ro":"da-totul-din-tine-fara-retineri.html","old":"trece rapid la treaba.","new":"trece rapid la treabă."},
{"ro":"da-totul-din-tine-fara-retineri.html","old":"pe care le obtiii","new":"pe care le obții"},
{"ro":"da-totul-din-tine-fara-retineri.html","old":"dovedești că să înregistrezi","new":"dovedești ca să înregistrezi"},
{"ro":"da-totul-din-tine-fara-retineri.html","old":"prelucrează acest informații","new":"prelucrează aceste informații"},
{"ro":"da-totul-din-tine-fara-retineri.html","old":"unei fințe supreme","new":"unei ființe supreme"},
{"ro":"egalul-lui-dumnezeu-pe-pamant.html","old":"cu ceilalți oamenii și","new":"cu ceilalți oameni și"},
{"ro":"egalul-lui-dumnezeu-pe-pamant.html","old":"se mișcă in interiorul unui artist","new":"se mișcă în interiorul unui artist"},
{"ro":"egalul-lui-dumnezeu-pe-pamant.html","old":"unei Entitati Sacre ce ar putea sa redea echilibru universal","new":"unei Entități Sacre ce ar putea să redea echilibrul universal"},
{"ro":"dumnezeu-le-a-pus-pe-toate-in-miscare-spre-folosul-lucrarii-sale.html","old":"Freddy Mercury","new":"Freddie Mercury"},
{"ro":"dumnezeu-le-a-pus-pe-toate-in-miscare-spre-folosul-lucrarii-sale.html","old":"(așa zis specialiști)","new":"(așa-ziși specialiști)"},
{"ro":"dumnezeu-le-a-pus-pe-toate-in-miscare-spre-folosul-lucrarii-sale.html","old":"realității reflectată de","new":"realității reflectate de"},
{"ro":"cu-voia-domnului.html","old":"Managerul, îl întrerupe","new":"Managerul îl întrerupe"},
{"ro":"cu-voia-domnului.html","old":"o tenta puternică","new":"o tentă puternică"},
{"ro":"cu-voia-domnului.html","old":"ți-as putea spune","new":"ți-aș putea spune"},
{"ro":"cu-voia-domnului.html","old":"acea trăsătura de personalitate","new":"acea trăsătură de personalitate"},
{"ro":"cu-voia-domnului.html","old":"Însa dacă schimbarea","new":"Însă dacă schimbarea"},
{"ro":"cu-voia-domnului.html","old":"susținut si eficace","new":"susținut și eficace"},
{"ro":"leadership-de-aur.html","old":"memoriei afective proprie unui","new":"memoriei afective proprii unui"},
{"ro":"leadership-de-aur.html","old":"unei povești trăită cândva","new":"unei povești trăite cândva"},
{"ro":"leadership-de-aur.html","old":"își încheie minunată carte","new":"își încheie minunata carte"},
{"ro":"leadership-de-aur.html","old":"Adevărată nebunie începe","new":"Adevărata nebunie începe"},
{"ro":"leadership-de-aur.html","old":"autor poate un caracter","new":"autor poate avea un caracter"},
{"ro":"leadership-de-aur.html","old":"acea parte conceptului de sine","new":"acea parte a conceptului de sine"},
{"ro":"leadership-de-aur.html","old":"valorii numită","new":"valorii numite"},
{"ro":"o-comunicare-buna-depinde-de-arta-de-a-asculta.html","old":"să îi felicită pe cei","new":"să îi felicite pe cei"},
{"ro":"o-comunicare-buna-depinde-de-arta-de-a-asculta.html","old":"acces la informație. înseamnă","new":"acces la informație. Înseamnă"},
{"ro":"o-comunicare-buna-depinde-de-arta-de-a-asculta.html","old":"depinde de artă de a asculta","new":"depinde de arta de a asculta"},
{"ro":"bunul-rau-si-sinele.html","old":"Nu avea voia să se implice","new":"Nu avea voie să se implice"},
{"ro":"bunul-rau-si-sinele.html","old":"pe jos pana la punctul","new":"pe jos până la punctul"},
{"ro":"bunul-rau-si-sinele.html","old":"se aflau in pericol","new":"se aflau în pericol"},
{"ro":"bunul-rau-si-sinele.html","old":"apel la calcul limitelor","new":"apel la calculul limitelor"},
{"ro":"bunul-rau-si-sinele.html","old":"să le accepți că atare","new":"să le accepți ca atare"},
{"ro":"bunul-rau-si-sinele.html","old":"pe măsură încercărilor","new":"pe măsura încercărilor"},
{"ro":"bunul-rau-si-sinele.html","old":"pe oameni aceia nevinovați","new":"pe oamenii aceia nevinovați"},
{"ro":"bunul-rau-si-sinele.html","old":"decide singur o formă de spontaneitate","new":"decide singur este o formă de spontaneitate"},
{"ro":"google-si-leadershipul.html","old":"verticale constituită de aspirațiile sale cele mai înalte.","new":"verticale constituite de aspirațiile sale cele mai înalte."},
{"ro":"google-si-leadershipul.html","old":"verticale constituită de aspirațiile sale cele mai înalte?","new":"verticale constituite de aspirațiile sale cele mai înalte?"},
{"ro":"google-si-leadershipul.html","old":"în prim planul știrilor","new":"în prim-planul știrilor"},
{"ro":"google-si-leadershipul.html","old":"într-un spațiul al râvnei","new":"într-un spațiu al râvnei"},
{"ro":"google-si-leadershipul.html","old":"îl parafrazez din nou Cornel","new":"îl parafrazez din nou pe Cornel"},
{"ro":"marea-cunoastere-nu-este-pentru-oricine-bantuie-fantomatic-pe-google.html","old":"Fără niciun un atac","new":"Fără niciun atac"},
{"ro":"marea-cunoastere-nu-este-pentru-oricine-bantuie-fantomatic-pe-google.html","old":"în plină iarna","new":"în plină iarnă"},
{"ro":"marea-cunoastere-nu-este-pentru-oricine-bantuie-fantomatic-pe-google.html","old":"scopul sufletul tău, plecând de la premiza","new":"scopul sufletului tău, plecând de la premisa"},
{"ro":"marea-cunoastere-nu-este-pentru-oricine-bantuie-fantomatic-pe-google.html","old":"prima ta replica","new":"prima ta replică"},
{"ro":"marea-cunoastere-nu-este-pentru-oricine-bantuie-fantomatic-pe-google.html","old":"toți legendări ca tine","new":"toți legendari ca tine"},
{"ro":"marea-cunoastere-nu-este-pentru-oricine-bantuie-fantomatic-pe-google.html","old":"unei creații concepută pentru a străluci, și aceasta creație","new":"unei creații concepute pentru a străluci, și această creație"},
{"ro":"marea-stiinta-poarta-o-taina-adanca.html","old":"ceea ce este unește invizibilul","new":"ceea ce unește invizibilul"},
{"ro":"marea-stiinta-poarta-o-taina-adanca.html","old":"Și ce la ce se referă","new":"Și la ce se referă"},
{"ro":"marea-stiinta-poarta-o-taina-adanca.html","old":"să găsești firului conducător","new":"să găsești firul conducător"},
{"ro":"marea-stiinta-poarta-o-taina-adanca.html","old":"O să m</em> <em>ă reîntorc","new":"O să mă</em> <em>reîntorc"}
]
EOF
python ro_fix.py --batch corrections/O020/ro_fixes.json
