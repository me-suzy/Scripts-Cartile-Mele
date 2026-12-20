# 2026-12-04T00:23:25 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python show_ro.py O044

# 2026-12-04T00:23:27 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && mkdir -p corrections/O044 && for i in 0 1 2; do python show_ro.py O044 $i; done

# 2026-12-04T00:23:36 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 3 4 5 6; do python show_ro.py O044 $i; done

# 2026-12-04T00:23:43 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 7 8 9 10; do python show_ro.py O044 $i; done

# 2026-12-04T00:23:56 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && ls; for i in 11 12 13 14 15; do python show_ro.py O044 $i; done > /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt; wc -c /c/Users/necul/AppData/Local/Temp/claude/571f1e1e614cb40e/433ba9d4-9a0c-490d-b283-26a4484f234f/scratchpad/b.txt

# 2026-12-04T00:24:01 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13; do python show_ro.py O044 $i | head -3; done; cat show_ro.py | head -40

# 2026-12-04T00:24:04 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 11 12 13; do python show_ro.py O044 $i; done

# 2026-12-04T00:24:10 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 14 15 16; do python show_ro.py O044 $i; done

# 2026-12-04T00:24:16 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && for i in 17 18 19 20; do python show_ro.py O044 $i; done

# 2026-12-04T00:24:29 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python -c "
import json,sys,re
sys.stdout.reconfigure(encoding='utf-8')
b=json.load(open('batches/O044.json',encoding='utf-8'))
print(b[0].keys())
for i,k in [(7,'metaph'),(9,'align'),(11,'blurred'),(1,'adds')]:
  for p in b[i].get('en_paras',[]):
    if k in p: print(i,re.sub('<[^>]+>','',p)[:600]);print()
"

# 2026-12-04T00:24:32 | 
cd "/e/Carte/BB/17 - Site Leadership" && f=$(find . -name "the-art-focused-around-a-single-drop-of-blood.html" | head -1); echo $f; grep -o "[^.]*metaph[^.]*\." "$f" | head; f2=$(find . -name "the-artist-and-his-art.html" | head -1); grep -o "[^.]*align[^.]*\." "$f2"; f3=$(find . -name "the-artist-and-the-triumph-of-his-art.html" | head -1); grep -o "[^.]*blurred[^.]*\." "$f3"

# 2026-12-04T00:24:54 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -o "[^.]*semi-asleep[^.]*\.[^.]*\." the-art-focused-around-a-single-drop-of-blood.html; grep -io "[^.]*Shakespeare[^.]*\." the-artist-and-his-art.html; grep -o "[^.]*I would say[^.]*\." the-artist-and-his-art.html

# 2026-12-04T00:24:56 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -io "[^.]*self-overcoming[^.]*\." the-art-focused-around-a-single-drop-of-blood.html; grep -io "[^.]*infinity[^.]*\." the-artist-and-his-art.html | head -3

# 2026-12-04T00:24:59 | 
cd "/e/Carte/BB/17 - Site Leadership/Principal/en" && grep -io "[^.]*attachment[^.]*?" the-art-focused-around-a-single-drop-of-blood.html; grep -io "[^.]*features[^.]*\." the-artist-and-the-triumph-of-his-art.html | head -3

# 2026-12-04T00:25:32 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && cat > corrections/O044/ro_fixes.json <<'EOF'
[
{"ro":"anatomia-unei-arte.html","old":"fără o doctrina clară","new":"fără o doctrină clară"},
{"ro":"anatomia-unei-arte.html","old":"ușor detectabila pe care","new":"ușor detectabilă pe care"},
{"ro":"anatomia-unei-arte.html","old":"peste una mai deschisa","new":"peste una mai deschisă"},
{"ro":"anatomia-unei-arte.html","old":"că este autentica și","new":"că este autentică și"},
{"ro":"ingerul-incatusat-in-lanturile-cauzalitatii.html","old":"se adăugă în buchetul","new":"se adaugă în buchetul"},
{"ro":"ingerul-incatusat-in-lanturile-cauzalitatii.html","old":"constantele pe le introduci","new":"constantele pe care le introduci"},
{"ro":"ingerul-incatusat-in-lanturile-cauzalitatii.html","old":"hotărârii a cărei efecte","new":"hotărârii ale cărei efecte"},
{"ro":"ingerul-incatusat-in-lanturile-cauzalitatii.html","old":"sincere, a unei trăiri","new":"sincere, al unei trăiri"},
{"ro":"starea-de-anxietate-a-mintii-care-declanseaza-transformarea.html","old":"celor mai dense deznădejdii","new":"celor mai dense deznădejdi"},
{"ro":"starea-de-anxietate-a-mintii-care-declanseaza-transformarea.html","old":"omului pentru descoperi materialul","new":"omului pentru a descoperi materialul"},
{"ro":"starea-de-anxietate-a-mintii-care-declanseaza-transformarea.html","old":"datoria față să propria","new":"datoria față de propria"},
{"ro":"starea-de-anxietate-a-mintii-care-declanseaza-transformarea.html","old":"distribuții de frecvența slabă","new":"distribuții de frecvență slabă"},
{"ro":"starea-de-anxietate-a-mintii-care-declanseaza-transformarea.html","old":"cu hotărârea lui de a-ți","new":"cu hotărârea ta de a-ți"},
{"ro":"starea-de-anxietate-a-mintii-care-declanseaza-transformarea.html","old":"puternic, a liderilor de excepție","new":"puternic, al liderilor de excepție"},
{"ro":"linia-aparent-haotica-a-genezei-operei.html","old":"cu elemente lui de conținut","new":"cu elementele lui de conținut"},
{"ro":"linia-aparent-haotica-a-genezei-operei.html","old":"așteaptând","new":"așteptând"},
{"ro":"linia-aparent-haotica-a-genezei-operei.html","old":"se înfaptuesc","new":"se înfăptuiesc"},
{"ro":"linia-aparent-haotica-a-genezei-operei.html","old":"căutările continue a elementelor","new":"căutările continue ale elementelor"},
{"ro":"aparenta-care-ucide-sufletele-superioare.html","old":"șlefui permanent si de a","new":"șlefui permanent și de a"},
{"ro":"arhitectul-destinelor.html","old":"autobuz din Montgomey","new":"autobuz din Montgomery"},
{"ro":"arhitectul-destinelor.html","old":"Am fost in vârful","new":"Am fost în vârful"},
{"ro":"arhitectul-destinelor.html","old":"stabilește-ti ca scop","new":"stabilește-ți ca scop"},
{"ro":"principiul-creatorului-de-arta.html","old":"* Nota:</span>","new":"* Notă:</span>"},
{"ro":"arta-concentrata-in-jurul-unei-picaturi-de-sange.html","old":"se învesmântează","new":"se înveșmântează"},
{"ro":"arta-concentrata-in-jurul-unei-picaturi-de-sange.html","old":"o metafiză a depășirii","new":"o metafizică a depășirii"},
{"ro":"arta-concentrata-in-jurul-unei-picaturi-de-sange.html","old":"pe care vroia să o dăruiască","new":"pe care voia să o dăruiască"},
{"ro":"arta-alchimiei-in-viziunea-artistica.html","old":"să știi devii un trandafir","new":"să știi să devii un trandafir"},
{"ro":"arta-alchimiei-in-viziunea-artistica.html","old":"vechii cabaliștii","new":"vechii cabaliști"},
{"ro":"arta-alchimiei-in-viziunea-artistica.html","old":"codurile secretele","new":"codurile secrete"},
{"ro":"arta-alchimiei-in-viziunea-artistica.html","old":"țineți o mână o carte","new":"țineți într-o mână o carte"},
{"ro":"arta-alchimiei-in-viziunea-artistica.html","old":"lipsite de importantă","new":"lipsite de importanță"},
{"ro":"artistul-si-arta-lui.html","old":"între diverite perspective","new":"între diverse perspective"},
{"ro":"artistul-si-arta-lui.html","old":"acțiunea transmisă sufletul rolului, determina","new":"acțiunea transmisă sufletului rolului, determina"},
{"ro":"artistul-si-arta-lui.html","old":"acțiunea transmisă sufletul rolului tău","new":"acțiunea transmisă sufletului rolului tău"},
{"ro":"artistul-si-arta-lui.html","old":"mă aliniam pe compoziției","new":"mă aliniam pe axa compoziției"},
{"ro":"artistul-si-arta-lui.html","old":"o emanație unei conștiințe","new":"o emanație a unei conștiințe"},
{"ro":"artistul-si-arta-lui.html","old":"Aceasta este „verigă intermediară”","new":"Aceasta este „veriga intermediară”"},
{"ro":"artistul-si-arta-lui.html","old":"Conteaza să iei","new":"Contează să iei"},
{"ro":"artistul-si-inceputurile-artei-sale.html","old":"înfrumuseța gradina","new":"înfrumuseța grădina"},
{"ro":"artistul-si-inceputurile-artei-sale.html","old":"într-un spațiul plin","new":"într-un spațiu plin"},
{"ro":"artistul-si-inceputurile-artei-sale.html","old":"Dar însăși faptul că","new":"Dar însuși faptul că"},
{"ro":"artistul-si-inceputurile-artei-sale.html","old":"pe care-l va avea aceasta asupra","new":"pe care-l va avea acesta asupra"},
{"ro":"artistul-si-inceputurile-artei-sale.html","old":"trăite prim comparație","new":"trăite prin comparație"},
{"ro":"artistul-si-triumful-artei-sale.html","old":"studiaza legile creatiei artistice","new":"studiază legile creației artistice"},
{"ro":"artistul-si-triumful-artei-sale.html","old":"Îți transformi capacitățile și condițiile de evoluție în premizele","new":"Îți transformi capacitățile și condițiile de evoluție în premisele"},
{"ro":"artistul-si-triumful-artei-sale.html","old":"A-ți transforma capacitățile și condițiile de evoluție în premizele","new":"A-ți transforma capacitățile și condițiile de evoluție în premisele"},
{"ro":"artistul-si-triumful-artei-sale.html","old":"altă domensiune","new":"altă dimensiune"},
{"ro":"artistul-si-triumful-artei-sale.html","old":"a te delimita e manifestările","new":"a te delimita de manifestările"},
{"ro":"artistul-si-triumful-artei-sale.html","old":"partea lăuntrica","new":"partea lăuntrică"},
{"ro":"artistul-si-triumful-artei-sale.html","old":"de ceea de văd","new":"de ceea ce văd"},
{"ro":"ochii-artistului-sunt-subordonati-valorilor-afective.html","old":"extensia un simț","new":"extensia unui simț"},
{"ro":"ochii-artistului-sunt-subordonati-valorilor-afective.html","old":"și numai această a devenit","new":"și numai aceasta a devenit"},
{"ro":"ochii-artistului-sunt-subordonati-valorilor-afective.html","old":"așa încât sa aud","new":"așa încât să aud"},
{"ro":"ochii-artistului-sunt-subordonati-valorilor-afective.html","old":"de a intregra","new":"de a integra"},
{"ro":"ochii-artistului-sunt-subordonati-valorilor-afective.html","old":"Ochi aceștia știu","new":"Ochii aceștia știu"},
{"ro":"ochii-artistului-dau-clipei-ceva-din-eternitate.html","old":"și acțiunea îndepărtată\"?","new":"și \"acțiunea îndepărtată\"?"},
{"ro":"ochii-artistului-dau-clipei-ceva-din-eternitate.html","old":"Arthur Philips","new":"Arthur Phillips"},
{"ro":"artistul-unei-vieti-care-isi-asuma-nemurirea.html","old":"unei vieții trăite","new":"unei vieți trăite"},
{"ro":"artistul-unei-vieti-care-isi-asuma-nemurirea.html","old":"văzut că un personaj","new":"văzut ca un personaj"},
{"ro":"artistul-unei-vieti-care-isi-asuma-nemurirea.html","old":"este însăși contrariul său","new":"este însuși contrariul său"},
{"ro":"artistul-unei-vieti-care-isi-asuma-nemurirea.html","old":"plină amintiri apăsătoare","new":"plină de amintiri apăsătoare"},
{"ro":"artistul-unei-lumi-nemarginite.html","old":"slujește rolulului","new":"slujește rolului"},
{"ro":"zborul-artistului-in-universul-sau-propriu.html","old":"din care a trebui să facă","new":"din care a trebuit să facă"},
{"ro":"zborul-artistului-in-universul-sau-propriu.html","old":"la ansamblu de prejudecăți","new":"la ansamblul de prejudecăți"},
{"ro":"zborul-artistului-in-universul-sau-propriu.html","old":"în contextul propriul tău univers","new":"în contextul propriului tău univers"},
{"ro":"zborul-artistului-in-universul-sau-propriu.html","old":"Tineretului, 1966.</span></p>","new":"Tineretului, 1966.</p>"},
{"ro":"artistul-care-si-a-deschis-ochii-asupra-artei.html","old":"la temeia Logosului","new":"la temelia Logosului"},
{"ro":"artistul-care-si-a-deschis-ochii-asupra-artei.html","old":"la cei carora le vânduse","new":"la cei cărora le vânduse"},
{"ro":"artistul-care-si-a-deschis-ochii-asupra-artei.html","old":"de presupusa superioritate","new":"de presupusă superioritate"},
{"ro":"ochiul-artistic.html","old":"își va amintit","new":"își va aminti"},
{"ro":"ochiul-artistic.html","old":"tăgadă, ca odată, undeva","new":"tăgadă, că odată, undeva"},
{"ro":"ochiul-artistic.html","old":"poate fi văzut că o reprezentare","new":"poate fi văzut ca o reprezentare"},
{"ro":"nivelul-artistic-in-leadership.html","old":"pe aceeași axa a forțelor","new":"pe aceeași axă a forțelor"},
{"ro":"nivelul-artistic-in-leadership.html","old":"vieții plină de răsturnări","new":"vieții pline de răsturnări"},
{"ro":"latura-artistica-a-firii-mele.html","old":"unei identității vizuale","new":"unei identități vizuale"},
{"ro":"latura-artistica-a-firii-mele.html","old":"privirii pierdută puțin","new":"privirii pierdute puțin"},
{"ro":"latura-artistica-a-firii-mele.html","old":"unei vieți plină de visare","new":"unei vieți pline de visare"}
]
EOF
python ro_fix.py --batch corrections/O044/ro_fixes.json 2>&1 | tail -30

# 2026-12-04T00:25:41 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O044/ro_fixes.json 2>&1 | grep -v ": OK" | head; echo; grep -c "" corrections/O044/ro_fixes.json

# 2026-12-04T00:25:48 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O044/ro_fixes.json 2>&1 | grep -c "found 0"; python - <<'EOF'
import json,glob,os
fx=json.load(open('corrections/O044/ro_fixes.json',encoding='utf-8'))
root=r'E:\Carte\BB\17 - Site Leadership\Principal'
for f in fx:
    p=glob.glob(os.path.join(root,'**',f['ro']),recursive=True)
    t=open(p[0],encoding='utf-8').read()
    if f['new'] not in t or (f['old'] in t and f['old'] not in f['new']): print('CHECK',f)
print('done')
EOF

# 2026-12-04T00:26:00 | 
cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline" && python ro_fix.py --batch corrections/O044/ro_fixes.json 2>&1 | grep -v "found 0"; cd "/e/Carte/BB/17 - Site Leadership/Principal"; find . -name "ochii-artistului-sunt-subordonati-valorilor-afective.html" | while read f; do echo "$f"; grep -o ".\{20\}a int.\{0,4\}gra.\{20\}" "$f"; done
