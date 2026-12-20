r"""
gaseste-diferente-flags-ro-en (cu fisierele Python).py

VARIANTA CARE INCLUDE SI ARTICOLELE PYTHON:
    vechi: Principal\ro\Python Files\  si  Principal\en\FISIERE PYTHON HTML\
    nou:   Principal 2022\ro\python\   si  Principal 2022\en\Python\
(singura diferenta fata de gaseste-diferente-flags-ro-en.py este CU_PYTHON = True)

1) Cauta erorile in site-ul VECHI:
       e:\\Carte\\BB\\17 - Site Leadership\\Principal\\ro\\   si   ...\\Principal\\en\\
2) Le COMPARA cu paginile omoloage din NOUL DESIGN (dupa rularea .bat-urilor):
       e:\\Carte\\BB\\17 - Site Leadership\\Principal 2022\\ro\\   si   ...\\Principal 2022\\en\\
3) AFISEAZA DOAR erorile care raman si in noul design (multe dispar la conversie)
   + erorile paginilor care nu exista inca in Principal 2022.
4) PARTEA 5: erorile care apar DOAR in noul design (introduse la conversie de scripturile din .bat).

Partile raportului:
  PARTEA 1 - Articole RO netraduse inca in EN (steag EN provizoriu) + pagini EN fara pagina RO
  PARTEA 2 - Neconcordante intre steagurile RO si EN (<!-- FLAGS_1 --> ... <!-- FLAGS -->)
  PARTEA 3 - Alte erori: link-uri gresite / lipsa / dublu slash, canonical, og:url, schema JSON,
             limba paginii, titluri si descrieri copiate, luni gresite in data, markeri lipsa,
             link-uri gresite in listele categoriilor, lead-uri duplicate etc.

Fiecare problema:  EROARE - <folder>\<limba>\<fisier>: <descriere>
La finalul fiecarui rand scrie explicit unde e greseala:
   [greseala e DOAR in designul nou (Principal 2022)]
   [greseala e in AMBELE design-uri (Principal si Principal 2022)]
   [pagina NU EXISTA inca in Principal 2022 -> greseala e DOAR in designul vechi (Principal)]
iar in PARTEA 1 felul paginii:
   [ARTICOL RO NETRADUS - nu exista inca pagina EN]
   [FISIER EN FARA PAGINA RO - exista in EN, dar nu are articol RO pereche]
Raportul se salveaza si intr-un .txt langa acest script. Nu modifica nimic in fisiere.

Optional (pentru teste):  python gaseste-diferente-flags-ro-en.py "<folder vechi>" "<folder nou>"
"""
import os
import re
import sys
import json
import html
import datetime
from collections import defaultdict, OrderedDict

try:
    sys.stdout.reconfigure(encoding='utf-8', errors='replace')
except Exception:
    pass

# True = verifica si articolele Python (subfolderele de mai jos); False = le foloseste doar ca sa nu raporteze link-uri moarte
CU_PYTHON = True

PRINCIPAL_VECHI = r"e:\Carte\BB\17 - Site Leadership\Principal"
PRINCIPAL_NOU = r"e:\Carte\BB\17 - Site Leadership\Principal 2022"
if len(sys.argv) > 2:
    PRINCIPAL_VECHI, PRINCIPAL_NOU = sys.argv[1], sys.argv[2]

SUBFOLDERE_PYTHON = {
    'vechi': {'ro': ['Python Files'], 'en': ['FISIERE PYTHON HTML']},
    'nou': {'ro': ['python'], 'en': ['Python']},
}
SITE = 'https://neculaifantanaru.com/'
FOLDER_SCRIPT = os.path.dirname(os.path.abspath(__file__))

# Pagini utilitare / speciale (nu sunt articole)
UTILITARE = {
    'index.html', 'directory.html', 'search.html', 'python-PROBA-EXEMPLU.html', 'Python - EXEMPLU EXAMPLE.html',
    'y_key_e479323ce281e459.html',
}
# Pagini de formular / mesaje: titlul difera firesc de H1
PAGINI_FORMULAR = {
    'feedback.html', 'feedback_thankyou.html', 'dezabonare.html', 'unsubscribe.html', 'newsletter.html',
    'newsletter_confirm.html', 'contact.html', 'abonament-membership.html', 'subscription-membership.html',
    'thank-you.html', 'feedback-thank-you.html',
}
LUNI = {
    'ro': ['Ianuarie', 'Februarie', 'Martie', 'Aprilie', 'Mai', 'Iunie', 'Iulie', 'August', 'Septembrie', 'Octombrie', 'Noiembrie', 'Decembrie'],
    'en': ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
}
_DIA = str.maketrans({'ă': 'a', 'â': 'a', 'î': 'i', 'ș': 's', 'ş': 's', 'ț': 't', 'ţ': 't',
                      'Ă': 'A', 'Â': 'A', 'Î': 'I', 'Ș': 'S', 'Ş': 'S', 'Ț': 'T', 'Ţ': 'T', 'Ȋ': 'I'})


# ----------------------------------------------------------------------------------------------
# Utilitare
# ----------------------------------------------------------------------------------------------
def norm(s):
    import unicodedata
    s = html.unescape(s or '').translate(_DIA)
    s = ''.join(ch for ch in unicodedata.normalize('NFKD', s) if not unicodedata.combining(ch)).lower()
    return re.sub(r'[^a-z0-9]+', ' ', s).strip()


def linia(text, poz):
    return text.count('\n', 0, poz) + 1


def url_pagina(lang, f):
    return SITE + ('en/' if lang == 'en' else '') + f


def alta_limba(lang):
    return 'en' if lang == 'ro' else 'ro'


def citeste(cale):
    with open(cale, 'r', encoding='utf-8', errors='replace') as fh:
        return fh.read()


def cheie_data(text_data):
    m = re.match(r'([A-Za-z]+)\s+(\d{1,2}),\s*(\d{4})', text_data or '')
    if not m:
        return (0, 0, 0)
    toate = LUNI['ro'] + LUNI['en']
    n = toate.index(m.group(1)) % 12 + 1 if m.group(1) in toate else 0
    return (int(m.group(3)), n, int(m.group(2)))


# ----------------------------------------------------------------------------------------------
# Extragerea informatiilor dintr-un fisier (design 'vechi' sau 'nou')
# ----------------------------------------------------------------------------------------------
def analizeaza(cale, lang, f, design):
    t = citeste(cale)
    poz_body = t.lower().find('<body')
    head = t[:poz_body if poz_body != -1 else len(t)]
    head_fc = re.sub(r'<!--[\s\S]*?-->', '', head)
    i = {'lang': lang, 'f': f, 'design': design}

    # steaguri (acelasi bloc in ambele design-uri)
    m = re.search(r'<!-- FLAGS_1 -->([\s\S]*?)<!-- FLAGS -->', t)
    i['flags_linie'] = linia(t, m.start()) if m else None
    links = re.findall(r'href="(https://neculaifantanaru\.com/[^"]*)"', m.group(1)) if m else []
    # steagurile se identifica dupa ETICHETA lor (imaginea flag_lang_ro/en in design vechi,
    # cunt_code +40 / +1 sau textul Romania / United States in design nou), nu dupa forma link-ului,
    # ca sa se vada cand steagul RO duce gresit la o pagina EN (sau invers)
    i['steag_ro'] = i['steag_en'] = None
    if m:
        for ma in re.finditer(r'<a\b([^>]*)>([\s\S]*?)</a>', m.group(1)):
            attrs, interior = ma.group(1), ma.group(2)
            mh = re.search(r'href="(https://neculaifantanaru\.com/[^"]*)"', attrs)
            if not mh:
                continue
            if 'flag_lang_ro' in interior or 'cunt_code="+40"' in attrs or '>Romania<' in interior:
                i['steag_ro'] = i['steag_ro'] or mh.group(1)
            elif 'flag_lang_en' in interior or 'cunt_code="+1"' in attrs or '>United States<' in interior:
                i['steag_en'] = i['steag_en'] or mh.group(1)
    if not i['steag_ro']:
        i['steag_ro'] = next((l for l in links if re.match(r'https://neculaifantanaru\.com/[^/]+\.html$', l)), None)
    if not i['steag_en']:
        i['steag_en'] = next((l for l in links if l.startswith(SITE + 'en/')), None)
    i['are_flags'] = bool(m)

    # tag-uri lipite din Google / Gemini / ChatGPT
    ai = list(re.finditer(r'<(span|strong)\b[^>]*\b(?:jsname|jsaction|jscontroller|jsuid|jsmodel|jslog|jsdata|data-ved)="[^>]*>', t))
    i['taguri_ai'] = None
    if ai:
        txt = re.sub(r'<[^>]+>', '', t[ai[0].end():ai[0].end() + 400]).strip()[:70]
        i['taguri_ai'] = (len(ai), linia(t, ai[0].start()), txt)
    p = t.find('neculaifantanaru.com//')
    i['dublu_slash'] = (t.count('neculaifantanaru.com//'), linia(t, p)) if p != -1 else None

    # head
    mt = re.search(r'<title>([\s\S]*?)</title>', head)
    i['title_raw'] = mt.group(1) if mt else None
    i['title'] = ' '.join(mt.group(1).split()) if mt else ''
    i['title_multilinie'] = bool(mt and '\n' in mt.group(1).strip())
    md = re.search(r'<meta name="description" content="(.*?)"', head)
    i['desc'] = md.group(1) if md else ''
    mc = re.search(r'<link rel="canonical" href="(.*?)"', head)
    i['canonical'] = (mc.group(1), linia(t, mc.start())) if mc else None
    mo = re.search(r'<meta property="og:url" content="(.*?)"', head)
    i['og_url'] = (mo.group(1), linia(t, mo.start())) if mo else None
    ml = re.search(r'<html\b[^>]*\blang="([^"]*)"', head_fc)
    i['html_lang'] = ml.group(1) if ml else None
    mloc = re.search(r'og:locale" content="([^"]*)"', head)
    i['og_locale'] = mloc.group(1) if mloc else None
    i['schema'] = []
    i['schema_invalid'] = []
    for mb in re.finditer(r'<script type="application/ld\+json">([\s\S]*?)</script>', head):
        try:
            json.loads(mb.group(1))
        except Exception as e:
            nr = linia(t, mb.start(1)) + getattr(e, 'lineno', 1) - 1
            randuri = t.splitlines()
            rand = randuri[nr - 1].strip() if 0 < nr <= len(randuri) else ''
            i['schema_invalid'].append((nr, rand))
        for k, pat in (('@id', r'"@id"\s*:\s*"([^"]*)"'), ('url', r'"url"\s*:\s*"(https://neculaifantanaru\.com/[^"]*\.html)"')):
            for v in re.findall(pat, mb.group(1)):
                i['schema'].append((k, v))
    i['autor_ro'] = bool(re.search(r'"url"\s*:\s*"https://neculaifantanaru\.com/despre\.html"', head))
    i['autor_en'] = bool(re.search(r'"url"\s*:\s*"https://neculaifantanaru\.com/en/about\.html"', head))

    valori = [i['title'], i['desc']] + re.findall(r'"(?:headline|name|description)"\s*:\s*"([^"\r\n]*)', head)
    i['umplutura'] = next((v.strip()[:50] for v in valori if v and (re.search(r'([A-Za-z])\1{5,}', v) or 'lorem ipsum' in v.lower())), None)

    # structura
    i['cat_start'] = t.count('<!-- ARTICOL CATEGORIE START -->')
    i['cat_final'] = t.count('<!-- ARTICOL CATEGORIE FINAL -->')
    i['art_start'] = t.count('<!-- ARTICOL START -->')
    i['art_final'] = t.count('<!-- ARTICOL FINAL -->')
    i['e_categorie_noua'] = design == 'nou' and '<article class="blog-box' in t

    # H1, lead, data
    clasa_h1 = 'den_articol' if design == 'vechi' else 'custom-h1'
    mh = re.search(r'<h1 class="' + clasa_h1 + r'" itemprop="name">([\s\S]*?)</h1>', t)
    i['h1'] = ' '.join(re.sub(r'<[^>]+>', '', mh.group(1)).split()) if mh else ''
    ma_h1 = re.search(r'<!-- ARTICOL START -->([\s\S]*?)<!-- ARTICOL FINAL -->', t)
    i['h1_toate'] = [' '.join(re.sub(r'<[^>]+>', '', x).split()) for x in
                     re.findall(r'<h1 class="' + clasa_h1 + r'" itemprop="name">([\s\S]*?)</h1>', ma_h1.group(1))] if ma_h1 else []
    i['lead'] = ''
    ma = re.search(r'<!-- ARTICOL START -->([\s\S]*?)<!-- ARTICOL FINAL -->', t)
    if ma:
        mp = re.search(r'<p class="text_obisnuit2"[^>]*>([\s\S]*?)</p>', ma.group(1))
        if mp:
            i['lead'] = ' '.join(re.sub(r'<[^>]+>', '', mp.group(1)).split())
    i['luni_gresite'] = []
    if design == 'vechi':
        tipare_data = [r'class="text_dreapta">\s*On\s+([A-Za-z]+)\s+\d{1,2},\s*\d{4}']
    else:
        tipare_data = [r'class="color-black">\s*On\s+([A-Za-z]+)\s+\d{1,2},\s*\d{4}', r'<time[^>]*>\s*([A-Za-z]+)\s+\d{1,2},\s*\d{4}']
    for tip in tipare_data:
        for mm in re.finditer(tip, t):
            if mm.group(1) not in LUNI[lang]:
                i['luni_gresite'].append((mm.group(1), linia(t, mm.start())))
    mdt = re.search(r'(?:class="text_dreapta"|class="color-black")>\s*On\s+([^,<]+,\s*\d{4})', t)
    i['data'] = mdt.group(1).strip() if mdt else ''

    # categorii
    i['cat'] = None
    if design == 'vechi' and i['cat_start'] and i['cat_final']:
        a = t.index('<!-- ARTICOL CATEGORIE START -->')
        b = t.index('<!-- ARTICOL CATEGORIE FINAL -->')
        sect = t[a:b] if b > a else ''
        sn = re.sub(r'<td width="\d+"><span class="den_articol">',
                    lambda x: '<td><span class="den_articol">' + ' ' * (len(x.group(0)) - len('<td><span class="den_articol">')), sect)
        sn = sn.replace('<td><p class="den_articol">', '<td><span class="den_articol">')
        bune = {x.start(): x.group(1).split('"')[0] for x in re.finditer(
            r'<td><span class="den_articol"><a href=\"(.*?)\" class="linkMare">(.*?)</a></span></td>', sn)}
        toate = [(x.start(), x.group(1)) for x in re.finditer(r'<td><span class="den_articol"><a href="([^"]*)"', sn)]
        rupte = [(href, linia(t, a + poz)) for poz, href in toate if poz not in bune]
        titluri = [bune[k] for k in sorted(bune)]
        butoane = re.findall(r'<div align="right" id="external2"><a href=\"(.*?)\">(?:cite(?:ș|ş|&#351;)te mai departe|read more) </a>', sect)
        i['cat'] = {'titluri': titluri, 'butoane': butoane, 'rupte': rupte, 'linkuri': [h.split('"')[0] for _, h in toate]}
    elif i['e_categorie_noua']:
        # fiecare <article> trebuie sa aiba ACELASI link la imagine, titlu si read more (desktop + mobil)
        inconsistente, linkuri = [], []
        for blk in re.findall(r'<article class="blog-box[\s\S]*?</article>', t):
            h = re.findall(r'<h2 class="custom-h1[^"]*"[^>]*>\s*<a href="([^"]+)"', blk)
            h += re.findall(r'<a href="([^"]+)" class="btn-setting', blk)
            h += re.findall(r'image-container">\s*<a href="([^"]+)"', blk)
            if h:
                linkuri.append(h[0])
                if len(set(h)) > 1:
                    titlu = re.search(r'<h2 class="custom-h1[^"]*"[^>]*>\s*<a [^>]*>([^<]*)</a>', blk)
                    inconsistente.append((titlu.group(1) if titlu else '?', sorted(set(h))))
        i['cat'] = {'inconsistente': inconsistente, 'linkuri': linkuri}
    return i


# ----------------------------------------------------------------------------------------------
# Afisare in timp real: preview pentru fiecare articol citit + loader pe ultima linie
# ----------------------------------------------------------------------------------------------
class Progres:
    BAR = 28

    def __init__(self, total):
        import time
        self.time = time
        self.total = max(total, 1)
        self.start = time.time()
        self.done = 0
        self.erori = 0

    @staticmethod
    def width():
        import shutil
        return max(60, shutil.get_terminal_size((120, 20)).columns - 1)

    @staticmethod
    def fmt(sec):
        sec = int(sec)
        return '{:02d}:{:02d}'.format(sec // 60, sec % 60)

    def _clear(self):
        sys.stdout.write('\r' + ' ' * self.width() + '\r')

    def _cut(self, s):
        w = self.width()
        return s if len(s) <= w else s[:w - 1] + '…'

    def show(self, eticheta, f):
        frac = self.done / self.total
        full = int(frac * self.BAR)
        el = self.time.time() - self.start
        eta = el / self.done * (self.total - self.done) if self.done else 0
        line = '[{}{}] {:5.1f}% {}/{} | {} (rămas ~{}) | citesc {}: {}'.format(
            '█' * full, '░' * (self.BAR - full), frac * 100, self.done, self.total,
            self.fmt(el), self.fmt(eta), eticheta, f)
        self._clear()
        sys.stdout.write(self._cut(line))
        sys.stdout.flush()

    def articol(self, eticheta, f, i):
        self.done += 1
        nr = '{:>{}}/{}'.format(self.done, len(str(self.total)), self.total)
        titlu = i.get('h1') or i.get('title', '').split(' | ')[0] or '-'
        if not i.get('are_flags'):
            semn, steag = '⚑', 'FĂRĂ FLAGS'
        else:
            alt = i['steag_en'] if i['lang'] == 'ro' else i['steag_ro']
            semn = '✔' if alt else '⚑'
            steag = 'steag {}: {}'.format('EN' if i['lang'] == 'ro' else 'RO', (alt or 'LIPSĂ').replace(SITE, ''))
        self._clear()
        sys.stdout.write(self._cut('{} {}  {:<16} {} — «{}»  | {}'.format(semn, nr, eticheta, f, titlu, steag)) + '\n')
        sys.stdout.flush()

    def eroare(self, eticheta, f, e):
        self.done += 1
        self.erori += 1
        self._clear()
        sys.stdout.write(self._cut('! {}/{}  {} {}  | NU POT CITI: {}'.format(self.done, self.total, eticheta, f, e)) + '\n')
        sys.stdout.flush()

    def etapa(self, text):
        self._clear()
        sys.stdout.write(text + '\n')
        sys.stdout.flush()

    def gata(self):
        self._clear()
        sys.stdout.write('[{}] 100.0% {}/{} | citite în {} | erori de citire: {}\n\n'.format(
            '█' * self.BAR, self.done, self.total, self.fmt(self.time.time() - self.start), self.erori))
        sys.stdout.flush()


def lista_fisiere(root, design):
    """(lang, sub, f) pentru toate paginile .html care vor fi citite (fara dubluri)."""
    out, vazute = [], set()
    for lang in ('ro', 'en'):
        subfoldere = [''] + (SUBFOLDERE_PYTHON[design][lang] if CU_PYTHON else [])
        for sub in subfoldere:
            d = os.path.join(root, lang, sub)
            if not os.path.isdir(d):
                continue
            for f in sorted(os.listdir(d)):
                if f.endswith('.html') and (lang, f) not in vazute:
                    vazute.add((lang, f))
                    out.append((lang, sub, f))
    return out


# ----------------------------------------------------------------------------------------------
# Incarcarea unui site (vechi sau nou)
# ----------------------------------------------------------------------------------------------
def incarca(root, design, prog=None):
    info = OrderedDict()
    for lang, sub, f in lista_fisiere(root, design):
        eticheta = '{} {}{}'.format(design.upper(), lang, '/' + sub if sub else '')
        if prog:
            prog.show(eticheta, f)
        cale = os.path.join(root, lang, sub, f)
        try:
            i = analizeaza(cale, lang, f, design)
            i['sub'] = sub
            i['mtime'] = os.path.getmtime(cale)
            info[(lang, f)] = i
            if prog:
                prog.articol(eticheta, f, i)
        except Exception as e:
            if prog:
                prog.eroare(eticheta, f, e)
            else:
                print("Nu pot citi {}: {}".format(cale, e))
    return info


# ----------------------------------------------------------------------------------------------
# Gasirea erorilor intr-un site. Fiecare eroare = (sectiune, lang, f, cod, text)
# Acelasi `cod` in ambele design-uri => eroarea persista.
# ----------------------------------------------------------------------------------------------
def gaseste_erori(info, root, design):
    erori = []

    def E(sectiune, lang, f, cod, text):
        erori.append((sectiune, lang, f, cod, text))

    def exista(lang, fisier):
        if (lang, fisier) in info:
            return True
        return any(os.path.exists(os.path.join(root, lang, sub, fisier)) for sub in SUBFOLDERE_PYTHON[design][lang])

    folder = os.path.basename(os.path.normpath(root))       # "Principal" sau "Principal 2022"

    def fis(lang, f):
        """Calea exacta a paginii: Principal\\en\\x.html sau Principal 2022\\ro\\x.html."""
        i = info.get((lang, f))
        sub = (i or {}).get('sub') or ''
        return '{}\\{}\\{}{}'.format(folder, lang, sub + '\\' if sub else '', f)

    def limba_link(u):
        return 'en' if '/en/' in u else 'ro'

    def steag_alt_brut(i):
        return i['steag_en'] if i['lang'] == 'ro' else i['steag_ro']

    def steag_alt(i):
        """Steagul celeilalte limbi, doar daca duce intr-adevar la o pagina din cealalta limba."""
        u = steag_alt_brut(i)
        return u if u and limba_link(u) == alta_limba(i['lang']) else None

    def steag_propriu(i):
        return i['steag_ro'] if i['lang'] == 'ro' else i['steag_en']

    def pereche_rupta(p):
        """True daca pagina p NU are un steag valid spre o pagina existenta din cealalta limba
        (steag lipsa, steag spre propria limba, sau spre o pagina inexistenta)."""
        u = steag_alt(p)
        return not u or (alta_limba(p['lang']), u.rsplit('/', 1)[-1]) not in info

    trimit_la = defaultdict(list)
    for (lang, f), i in info.items():
        alt = steag_alt(i)
        if alt:
            trimit_la[alt].append(f)

    def reciproc(i):
        alt = steag_alt(i)
        if not alt:
            return True
        p = info.get((alta_limba(i['lang']), alt.rsplit('/', 1)[-1]))
        return bool(p) and steag_alt(p) == url_pagina(i['lang'], i['f'])

    # ---------------- PARTEA 1: netraduse ----------------
    netraduse = set()
    fara_pereche_pe_data = defaultdict(list)
    for (lang, f), i in info.items():
        if f not in UTILITARE and not i['umplutura'] and not reciproc(i) and cheie_data(i['data']) != (0, 0, 0):
            fara_pereche_pe_data[(lang, cheie_data(i['data']))].append(f)

    def sugestie(i):
        al = alta_limba(i['lang'])
        cand = fara_pereche_pe_data.get((al, cheie_data(i['data'])), [])
        if not cand:
            return ''
        return ' | POSIBILA TRADUCERE (aceeasi data): {} -> verifica titlul si pune-o in steag'.format(
            ', '.join('{} "{}"'.format(fis(al, c), info[(al, c)]['title'].split(' | ')[0]) for c in cand))

    for (lang, f), i in info.items():
        if f in UTILITARE or i['umplutura'] or not steag_alt(i) or reciproc(i):
            continue
        if trimit_la.get(url_pagina(lang, f)):
            continue
        # pagina spre care trimite steagul exista, dar steagul ei inapoi e stricat (lipsa / spre propria
        # limba / spre o pagina inexistenta): articolul ESTE tradus, greseala e in steagul paginii pereche
        # (raportata in PARTEA 2), deci nu il trec la netraduse
        p = info.get((alta_limba(lang), steag_alt(i).rsplit('/', 1)[-1]))
        if p and pereche_rupta(p):
            continue
        netraduse.add((lang, f))
        if lang == 'ro':
            E(1, lang, f, 'netradus', '[ARTICOL RO NETRADUS - nu exista inca pagina EN] ({}) "{}" - steag EN provizoriu: {}{}'.format(
                i['data'], i['title'].split(' | ')[0], steag_alt(i).replace(SITE, ''), sugestie(i)))
        else:
            E(1, lang, f, 'fara_ro', '[FISIER EN FARA PAGINA RO - exista in EN, dar nu are articol RO pereche] - steag RO provizoriu: {}{}'.format(
                steag_alt(i).replace(SITE, ''), sugestie(i)))

    # ---------------- PARTEA 2: steaguri ----------------
    for (lang, f), i in info.items():
        if f == 'index.html' or i['umplutura']:
            continue
        al = alta_limba(lang)
        if not i['are_flags']:
            if f not in UTILITARE:
                E(2, lang, f, 'flags_lipsa', 'lipseste sectiunea <!-- FLAGS_1 --> ... <!-- FLAGS -->')
            continue
        prop = steag_propriu(i)
        if prop and prop != url_pagina(lang, f):
            E(2, lang, f, 'steag_propriu', 'steagul {} (linia ~{}) duce la {} in loc de pagina insasi ({})'.format(
                lang.upper(), i['flags_linie'], prop.replace(SITE, ''), url_pagina(lang, f).replace(SITE, '')))
        if not prop:
            E(2, lang, f, 'steag_propriu_lipsa', 'lipseste steagul {} (sau link-ul e scris gresit, ex. dublu slash)'.format(lang.upper()))
        alt = steag_alt(i)
        cine = trimit_la.get(url_pagina(lang, f), [])
        nume_steag = 'RO (Romania)' if al == 'ro' else 'EN (United States)'
        if len(cine) == 1:
            corect = ' CORECT: {} trimite deja aici -> pune steagul {} = {}'.format(
                fis(al, cine[0]), nume_steag, url_pagina(al, cine[0]))
        elif cine:
            corect = ' Pagini {} care trimit aici: {} - verifica manual'.format(al.upper(), ', '.join(fis(al, c) for c in cine))
        else:
            corect = ''
        if not alt:
            brut = steag_alt_brut(i)
            if brut and f not in UTILITARE:
                E(2, lang, f, 'steag_alt_lipsa', 'steagul {} (linia ~{}) duce la {} - un link {}, nu {}.{}'.format(
                    nume_steag, i['flags_linie'], brut.replace(SITE, ''), limba_link(brut).upper(), al.upper(), corect))
            elif f not in UTILITARE:
                E(2, lang, f, 'steag_alt_lipsa', 'lipseste steagul {} (sau link-ul e scris gresit, ex. dublu slash).{}'.format(
                    nume_steag, corect))
            continue
        if reciproc(i) or not cine:
            continue
        fa = alt.rsplit('/', 1)[-1]
        p = info.get((al, fa))
        situatie = ('{} NU EXISTA'.format(fis(al, fa)) if not p else
                    '{} are steagul inapoi catre {}'.format(fis(al, fa), (steag_alt_brut(p) or '-').replace(SITE, '')))
        E(2, lang, f, 'nereciproc', 'steagul {} duce la {} ({}).{}'.format(nume_steag, alt.replace(SITE, ''), situatie, corect))
    for tinta, surse in trimit_la.items():
        if len(surse) > 1:
            ls = 'ro' if '/en/' in tinta else 'en'
            reale = [s for s in surse if s not in UTILITARE and (ls, s) not in netraduse]
            if len(reale) > 1:
                for s in reale:
                    E(2, ls, s, 'steag_duplicat', 'mai multe pagini {} au acelasi steag catre {}: {} (doar una e traducerea)'.format(
                        ls.upper(), tinta.replace(SITE, ''), ', '.join(fis(ls, x) for x in reale)))

    # ---------------- PARTEA 3: alte erori ----------------
    titluri, descrieri, leaduri = defaultdict(list), defaultdict(list), defaultdict(list)
    for (lang, f), i in info.items():
        if i['umplutura']:
            E(3, lang, f, 'umplutura', 'text de umplutura in <head>: "{}" (pagina neterminata / utilitara - scripturile o ignora)'.format(i['umplutura']))
            continue
        asteptat = url_pagina(lang, f)
        acceptate = [asteptat] + ([url_pagina(lang, '')] if f == 'index.html' else [])

        if i['taguri_ai']:
            E(3, lang, f, 'taguri_ai', '{} tag-uri <span>/<strong> copiate din Google/Gemini/ChatGPT (jsname, jsaction, jscontroller...) - primul la linia {}, inainte de textul "{}". Sterge tag-urile, pastreaza textul.'.format(*i['taguri_ai']))
        if i['dublu_slash']:
            E(3, lang, f, 'dublu_slash', 'URL cu dublu slash "neculaifantanaru.com//" de {} ori (prima la linia {})'.format(*i['dublu_slash']))
        if i['canonical'] and i['canonical'][0] not in acceptate:
            E(3, lang, f, 'canonical', 'canonical (linia {}) = {} - corect: {}'.format(i['canonical'][1], i['canonical'][0], asteptat))
        if i['og_url'] and i['og_url'][0] not in acceptate:
            E(3, lang, f, 'og_url', 'og:url (linia {}) = {} - corect: {}'.format(i['og_url'][1], i['og_url'][0], asteptat))
        if f != 'index.html':
            gresite = sorted({v for k, v in i['schema'] if v.split('#')[0] != asteptat
                              and not any(x in v for x in ('about.html', 'despre.html', 'logo', '/images/'))})
            for v in gresite:
                E(3, lang, f, 'schema_url', 'schema JSON @id/url = {} - corect: {}'.format(v, asteptat))
        for ln, rand in i['schema_invalid']:
            E(3, lang, f, 'schema_invalid', 'schema JSON (ld+json) INVALIDA la linia {}: {}  -> ghilimele " in text: pune \' in loc de "'.format(ln, rand[:160]))
        if lang == 'ro' and i['autor_en']:
            E(3, lang, f, 'autor', 'autorul din schema JSON trimite la pagina EN (en/about.html) - corect: despre.html')
        if lang == 'en' and i['autor_ro']:
            E(3, lang, f, 'autor', 'autorul din schema JSON trimite la pagina RO (despre.html) - corect: en/about.html')
        if i['html_lang'] and not i['html_lang'].lower().startswith(lang):
            E(3, lang, f, 'html_lang', '<html lang="{}"> - corect: lang="{}"'.format(i['html_lang'], 'ro' if lang == 'ro' else 'en-US'))
        if i['og_locale'] and not i['og_locale'].lower().startswith(lang):
            E(3, lang, f, 'og_locale', 'og:locale="{}" - corect: "{}"'.format(i['og_locale'], 'ro-RO' if lang == 'ro' else 'en'))
        if not i['title_raw'] and f not in UTILITARE:
            E(3, lang, f, 'title_lipsa', 'lipseste tagul <title>')
        elif i['title_multilinie']:
            E(3, lang, f, 'title_multilinie', '<title> este rupt pe mai multe randuri')
        if lang == 'ro' and '(en)' in i['title']:
            E(3, lang, f, 'title_en', 'titlul contine "(en)" intr-o pagina RO: {} (head copiat din EN?)'.format(i['title']))
        if f != 'index.html' and 'Official Website' in i['title']:
            E(3, lang, f, 'title_index', 'titlul este al paginii principale: {} (head copiat din index.html?)'.format(i['title']))
        if i['title']:
            titluri[(lang, i['title'])].append(f)
        if i['desc']:
            descrieri[(lang, i['desc'])].append(f)
        if i['lead'] and len(i['lead']) > 30:
            leaduri[(lang, norm(i['lead']))].append(f)
        if len(i['h1_toate']) > 1:
            E(3, lang, f, 'h1_multiplu', 'articolul are {} tag-uri <h1> (titlu rupt in doua?): {}'.format(
                len(i['h1_toate']), ' || '.join('"{}"'.format(x) for x in i['h1_toate'])))
        if i['h1'] and i['title']:
            ch1 = set(norm(i['h1']).split())
            ct = set(norm(i['title'].split(' | ')[0]).split())
            if ch1 and len(ch1 & ct) / len(ch1) < 0.5 and f not in PAGINI_FORMULAR:
                E(3, lang, f, 'title_h1', 'titlul NU corespunde articolului: <title> "{}" vs <h1> "{}" (copiat sau in alta limba?)'.format(
                    i['title'].split(' | ')[0], i['h1']))
            elif norm(i['title'].split(' | ')[0]) != norm(i['h1']) and f not in PAGINI_FORMULAR:
                E(4, lang, f, 'de_verificat_h1', '<title> "{}" vs <h1> "{}"'.format(i['title'].split(' | ')[0], i['h1']))
        luni_vazute = set()
        for luna, ln in i['luni_gresite']:
            if luna not in luni_vazute:
                luni_vazute.add(luna)
                E(3, lang, f, 'luna_' + luna, 'data contine luna "{}" (linia {}) - corect in {}: {}'.format(luna, ln, lang.upper(), ', '.join(LUNI[lang])))

        # structura
        if design == 'vechi':
            if i['cat_start'] or i['cat_final']:
                if i['cat_start'] and not i['cat_final']:
                    E(3, lang, f, 'markeri_categorie', 'are <!-- ARTICOL CATEGORIE START --> dar LIPSESTE <!-- ARTICOL CATEGORIE FINAL -->')
                elif i['cat_final'] and not i['cat_start']:
                    E(3, lang, f, 'markeri_categorie', 'are <!-- ARTICOL CATEGORIE FINAL --> dar LIPSESTE <!-- ARTICOL CATEGORIE START -->')
            elif f not in UTILITARE and (bool(i['art_start']) != bool(i['art_final'])):
                E(3, lang, f, 'markeri_articol', 'lipseste {}'.format('<!-- ARTICOL FINAL -->' if i['art_start'] else '<!-- ARTICOL START -->'))
        else:
            if not i['e_categorie_noua'] and f not in UTILITARE and (bool(i['art_start']) != bool(i['art_final'])):
                E(3, lang, f, 'markeri_articol', 'lipseste {}'.format('<!-- ARTICOL FINAL -->' if i['art_start'] else '<!-- ARTICOL START -->'))

        # categorii: link-uri gresite / decalate / inexistente
        c = i['cat']
        if c and design == 'vechi':
            for href, ln in c['rupte']:
                E(3, lang, f, 'cat_linkuri', 'titlul articolului {} din lista categoriei (linia {}) e RUPT (tag-uri HTML in titlu sau neinchis) -> link-urile de dupa el se decaleaza'.format(
                    href.rsplit('/', 1)[-1], ln))
            if len(c['butoane']) != len(c['titluri']):
                E(3, lang, f, 'cat_linkuri', 'numar butoane read more / citeste mai departe ({}) diferit de numarul de titluri ({}) -> link-uri decalate'.format(
                    len(c['butoane']), len(c['titluri'])))
            dif = [(t_, b_) for t_, b_ in zip(c['titluri'], c['butoane']) if t_ != b_]
            if len(dif) > 3:
                E(3, lang, f, 'cat_linkuri', '{} butoane duc la alt articol decat titlul lor (decalaj). Primul: titlu {} / buton {}'.format(
                    len(dif), dif[0][0].replace(SITE, ''), dif[0][1].replace(SITE, '')))
            else:
                for t_, b_ in dif:
                    E(3, lang, f, 'cat_linkuri', 'butonul duce la {} dar titlul articolului duce la {} (copy-paste?)'.format(
                        b_.replace(SITE, ''), t_.replace(SITE, '')))
        elif c:
            for titlu, hrefs in c['inconsistente']:
                E(3, lang, f, 'cat_linkuri', 'articolul "{}" din lista are link-uri diferite la imagine/titlu/read more: {}'.format(
                    titlu, ', '.join(h.replace(SITE, '') for h in hrefs)))
        if c:
            lipsa = []
            for h in c['linkuri'] + c.get('butoane', []):
                if h.startswith(SITE) and h.endswith('.html'):
                    rest = h[len(SITE):]
                    lh = 'en' if rest.startswith('en/') else 'ro'
                    fh = rest.rsplit('/', 1)[-1]
                    if '/' not in rest.replace('en/', '', 1) and not exista(lh, fh) and rest not in lipsa:
                        lipsa.append(rest)
            if lipsa:
                E(3, lang, f, 'cat_lipsa', '{} articole din lista categoriei NU EXISTA (link mort sau fisier lipsa): {}{}'.format(
                    len(lipsa), ', '.join(lipsa[:6]), ' ...' if len(lipsa) > 6 else ''))

    for (lang, t_), fs in titluri.items():
        if len(fs) > 1:
            for f in fs:
                E(3, lang, f, 'titlu_duplicat', 'titlul "{}" e identic in: {}'.format(t_, ', '.join(x for x in fs if x != f)))
    for (lang, d_), fs in descrieri.items():
        if len(fs) > 1:
            for f in fs:
                E(3, lang, f, 'descriere_duplicat', 'description identica in: {} -> "{}..."'.format(', '.join(x for x in fs if x != f), d_[:80]))
    for (lang, l_), fs in leaduri.items():
        serie = {re.sub(r'(-[IVX]+)?\.html$', '', x) for x in fs}
        if len(fs) > 1 and len(serie) > 1:
            for f in fs:
                E(3, lang, f, 'lead_duplicat', 'incepe cu aceeasi fraza ca: {} -> "{}..."'.format(', '.join(x for x in fs if x != f), l_[:80]))
    return erori


# ----------------------------------------------------------------------------------------------
# Main: vechi -> nou -> afiseaza doar ce ramane
# ----------------------------------------------------------------------------------------------
def main():
    eticheta = ' (CU fisierele Python)' if CU_PYTHON else ''
    total = len(lista_fisiere(PRINCIPAL_VECHI, 'vechi')) + len(lista_fisiere(PRINCIPAL_NOU, 'nou'))
    prog = Progres(total)
    prog.etapa("Citesc site-ul VECHI: {} ...".format(PRINCIPAL_VECHI))
    vechi = incarca(PRINCIPAL_VECHI, 'vechi', prog)
    prog.etapa("Citesc NOUL DESIGN:   {} ...".format(PRINCIPAL_NOU))
    nou = incarca(PRINCIPAL_NOU, 'nou', prog)
    prog.gata()
    print("Caut erorile (comparatii intre pagini) ...", flush=True)
    print("Citite: vechi {} RO + {} EN | nou {} RO + {} EN".format(
        sum(1 for k in vechi if k[0] == 'ro'), sum(1 for k in vechi if k[0] == 'en'),
        sum(1 for k in nou if k[0] == 'ro'), sum(1 for k in nou if k[0] == 'en')))

    erori_vechi = gaseste_erori(vechi, PRINCIPAL_VECHI, 'vechi')
    erori_nou = gaseste_erori(nou, PRINCIPAL_NOU, 'nou')
    in_nou = {(lang, f, cod) for (_, lang, f, cod, _) in erori_nou}

    fv = os.path.basename(os.path.normpath(PRINCIPAL_VECHI))
    fn_ = os.path.basename(os.path.normpath(PRINCIPAL_NOU))
    LOC_VECHI = '[pagina NU EXISTA inca in {} -> greseala e DOAR in designul vechi ({})]'.format(fn_, fv)
    LOC_AMBELE = '[greseala e in AMBELE design-uri ({} si {})]'.format(fv, fn_)
    LOC_NOU = '[greseala e DOAR in designul nou ({})]'.format(fn_)

    ramase = defaultdict(list)
    disparute = 0
    for sectiune, lang, f, cod, text in erori_vechi:
        if (lang, f) not in nou:
            ramase[sectiune].append((lang, f, text + '   ' + LOC_VECHI))
        elif (lang, f, cod) in in_nou:
            ramase[sectiune].append((lang, f, text + '   ' + LOC_AMBELE))
        else:
            disparute += 1

    folder_vechi = os.path.basename(os.path.normpath(PRINCIPAL_VECHI))
    folder_nou = os.path.basename(os.path.normpath(PRINCIPAL_NOU))

    def cale(root_nume, info, lang, f):
        """Principal\\en\\x.html  /  Principal 2022\\ro\\python\\x.html"""
        i = info.get((lang, f))
        sub = (i or {}).get('sub') or ''
        return '{}\\{}\\{}{}'.format(root_nume, lang, sub + '\\' if sub else '', f)

    def afis(lang, f, info):
        """Unde se afla greseala: in design vechi si/sau in design nou."""
        if info is nou:
            return cale(folder_nou, nou, lang, f)
        if (lang, f) in nou:
            return '{} (si la fel in {})'.format(cale(folder_vechi, vechi, lang, f), cale(folder_nou, nou, lang, f))
        return cale(folder_vechi, vechi, lang, f)

    def afis_nou(lang, f):
        return cale(folder_nou, nou, lang, f)

    L = ['RAPORT gaseste-diferente-flags-ro-en.py{} - {}'.format(eticheta, datetime.datetime.now().strftime('%Y-%m-%d %H:%M')),
         'Site vechi:   {}'.format(PRINCIPAL_VECHI),
         'Noul design:  {}'.format(PRINCIPAL_NOU),
         'Se afiseaza DOAR erorile din site-ul vechi care RAMAN si in noul design (sau pagina nu exista inca acolo).']
    titluri_sectiuni = {
        1: 'PARTEA 1 - ARTICOLE NETRADUSE',
        2: 'PARTEA 2 - NECONCORDANTE INTRE STEAGURILE RO SI EN',
        3: 'PARTEA 3 - ALTE ERORI (link-uri, head, titluri, descrieri, date, categorii)',
        4: 'DE VERIFICAT (nu neaparat greseli): titlul difera de H1',
    }
    total = 0
    for s in (1, 2, 3, 4):
        lst = ramase.get(s, [])
        L += ['', '=' * 90, '{}  [{}]'.format(titluri_sectiuni[s], len(lst)), '=' * 90]
        if not lst:
            L.append('Nicio eroare ramasa.')
        for lang, f, text in lst:
            if s == 4:
                L.append('    {}: {}'.format(afis(lang, f, vechi), text))
            else:
                L.append('EROARE - {}: {}'.format(afis(lang, f, vechi), text))
                total += 1
    # ---------------- PARTEA 5: erori care apar DOAR in noul design ----------------
    in_vechi = {(lang, f, cod) for (_, lang, f, cod, _) in erori_vechi}
    # doar paginile care exista si in site-ul vechi (paginile noi / de test din 2022 nu sunt erori de conversie)
    doar_nou = [(s, lang, f, cod, text) for (s, lang, f, cod, text) in erori_nou
                if s != 4 and (lang, f, cod) not in in_vechi and (lang, f) in vechi]
    pagini_doar_in_nou = sorted({afis_nou(l, f) for (s, l, f, c, t) in erori_nou if (l, f) not in vechi})

    def sursa_modificata_dupa_generare(lang, f, text):
        """True daca pagina sau oricare pagina mentionata in eroare (ex. perechea din steag) a fost
        modificata in Principal DUPA ce pagina corespunzatoare a fost generata in Principal 2022."""
        pagini = {(lang, f)}
        for nume in re.findall(r'([\w.-]+\.html)', text):
            pagini.add(('ro', nume))
            pagini.add(('en', nume))
        for k in pagini:
            a, b = vechi.get(k), nou.get(k)
            if a and b and b['mtime'] < a['mtime']:
                return True
        return False

    # o eroare care apare in foarte multe pagini vine din modelul / template-ul conversiei -> ramane si dupa regenerare
    cate_pe_cod = defaultdict(int)
    for x in doar_nou:
        cate_pe_cod[x[3]] += 1
    # ...dar daca la aproape toate paginile cu acel cod sursa a fost corectata dupa generare, e de regenerat, nu template
    regen_pe_cod = defaultdict(int)
    for x in doar_nou:
        if sursa_modificata_dupa_generare(x[1], x[2], x[4]):
            regen_pe_cod[x[3]] += 1
    # pagini din Principal 2022 care NU au mai trecut prin .bat de mult: data lor e mai veche decat data
    # la care au fost generate cele mai multe pagini din aceeasi limba (fluxul: fisiere_html -> .bat -> fisiere_gata -> copiere manuala)
    data_majoritara = {}
    for lg in ('ro', 'en'):
        zile = defaultdict(int)
        for (l2, f2), inf in nou.items():
            if l2 == lg and inf.get('mtime'):
                zile[datetime.date.fromtimestamp(inf['mtime'])] += 1
        if zile:
            data_majoritara[lg] = max(zile, key=zile.get)

    def invechita(lang, f):
        inf = nou.get((lang, f))
        if not inf or not inf.get('mtime') or lang not in data_majoritara:
            return None
        d = datetime.date.fromtimestamp(inf['mtime'])
        return d if d < data_majoritara[lang] else None

    reale, de_regenerat = [], []
    for x in doar_nou:
        if invechita(x[1], x[2]):
            de_regenerat.append(x)
            continue
        frecvent = cate_pe_cod[x[3]] > 100 and regen_pe_cod[x[3]] < 0.9 * cate_pe_cod[x[3]]
        if not frecvent and sursa_modificata_dupa_generare(x[1], x[2], x[4]):
            de_regenerat.append(x)
        else:
            reale.append(x)
    L += ['', '=' * 90, 'PARTEA 5 - ERORI CARE APAR DOAR IN NOUL DESIGN  [{}]'.format(len(doar_nou)), '=' * 90]

    # 5a) erori reale de conversie
    L += ['', '--- 5a) ERORI REALE DE CONVERSIE (de reparat in scripturile din .bat)  [{}] ---'.format(len(reale))]
    if not reale:
        L.append('Nicio eroare.')
    pe_cod = OrderedDict()
    for x in reale:
        pe_cod.setdefault(x[3], []).append(x)
    total_nou = 0
    for cod, lst in pe_cod.items():
        if len(lst) > 20:
            # aceeasi eroare in multe pagini -> de obicei vine din modelul / template-ul folosit la conversie
            limbi = sorted({x[1].upper() for x in lst})
            exemple = ', '.join(afis_nou(x[1], x[2]) for x in lst[:5])
            L.append('EROARE (DOAR IN NOUL DESIGN) - {} pagini {}: {}   | exemple: {} ...   (aceeasi eroare in multe pagini -> verifica modelul/template-ul folosit la conversie)   {}'.format(
                len(lst), '+'.join(limbi), lst[0][4], exemple, LOC_NOU))
        else:
            for s, lang, f, c, text in lst:
                L.append('EROARE (DOAR IN NOUL DESIGN) - {}: {}   {}'.format(afis(lang, f, nou), text, LOC_NOU))
        total_nou += 1 if len(lst) > 20 else len(lst)

    # 5b) dispar prin regenerare (sursa a fost corectata dupa ce pagina a fost generata)
    L += ['', '--- 5b) SE REZOLVA PRIN REGENERARE: sursa din Principal a fost corectata DUPA generarea in Principal 2022  [{}] ---'.format(len(de_regenerat)),
          'Ruleaza din nou bebe-metoda-1-ro-NOU.bat / bebe-metoda-1-en-NOU.bat pe aceste pagini.',
          'Aici intra si paginile din Principal 2022 mai vechi decat restul (nu au mai fost puse in C:\\Folder1\\fisiere_html ->',
          '.bat -> fisiere_gata -> copiate in Principal 2022): greselile lor sunt de la vechea conversie, nu din scripturile actuale.']
    if not de_regenerat:
        L.append('Nimic de regenerat.')
    pe_cod_r = OrderedDict()
    for x in de_regenerat:
        pe_cod_r.setdefault(x[3], []).append(x)
    def nota_veche(x):
        d = invechita(x[1], x[2])
        return ' (in {} din {}, netrecuta prin .bat de atunci)'.format(folder_nou, d) if d else ''

    for cod, lst in pe_cod_r.items():
        if len(lst) <= 5:
            # putine pagini: fiecare pe randul ei, cu textul complet al erorii
            for x in lst:
                L.append('    EROARE - {}{}: {}   {}'.format(afis_nou(x[1], x[2]), nota_veche(x), x[4], LOC_NOU))
            continue
        fis_r = sorted({afis_nou(x[1], x[2]) + nota_veche(x) for x in lst})
        L.append('    {} pagini - {}   | pagini: {}{}   {}'.format(
            len(fis_r), re.sub(r'^\S+: ', '', lst[0][4])[:200], ', '.join(fis_r[:8]), ' ...' if len(fis_r) > 8 else '', LOC_NOU))
    if pagini_doar_in_nou:
        L += ['', '(Nu sunt incluse {} pagini care exista DOAR in Principal 2022, nu si in Principal - ex. pagini de test sau articole Python: {}{})'.format(
            len(pagini_doar_in_nou), ', '.join(pagini_doar_in_nou[:6]), ' ...' if len(pagini_doar_in_nou) > 6 else '')]

    erori_reale_vechi = sum(1 for e in erori_vechi if e[0] != 4)
    L += ['', '=' * 90, 'REZUMAT', '=' * 90,
          'Erori in site-ul vechi:                 {}'.format(erori_reale_vechi),
          'Disparute in noul design:               {}'.format(sum(1 for e in erori_vechi if e[0] != 4) - total),
          'RAMAN (afisate mai sus):                {}'.format(total),
          '   din care pagini inexistente in 2022: {}'.format(sum(1 for s in (1, 2, 3) for x in ramase.get(s, []) if 'NU EXISTA inca in Principal 2022' in x[2])),
          'Erori DOAR in noul design:              {}'.format(len(doar_nou)),
          '   reale, de conversie (5a):            {} (afisate in {} randuri; cele repetate in multe pagini sunt grupate)'.format(len(reale), total_nou),
          '   se rezolva prin regenerare (5b):     {}'.format(len(de_regenerat))]

    text = '\n'.join(L) + '\n'
    print(text)
    nume = 'raport-gaseste-diferente-flags-ro-en{}_{}.txt'.format('-CU-PYTHON' if CU_PYTHON else '',
                                                                    datetime.datetime.now().strftime('%Y%m%d_%H%M%S'))
    cale = os.path.join(FOLDER_SCRIPT, nume)
    with open(cale, 'w', encoding='utf-8') as fh:
        fh.write(text)
    print('Raport salvat: {}'.format(cale))

    # ---- lista separata: titlurile articolelor RO netraduse in EN, unul sub altul ----
    titluri_netraduse = []
    fisiere_netraduse = []
    for sectiune, lang, f, cod, _ in erori_vechi:
        if cod != 'netradus' or lang != 'ro':
            continue
        if (lang, f) in nou and (lang, f, cod) not in in_nou:
            continue                                   # aceeasi regula ca in PARTEA 1: doar cele care raman
        i = vechi.get((lang, f), {})
        titlu = i.get('h1') or i.get('title', '').split(' | ')[0].strip() or f
        if titlu not in titluri_netraduse:
            titluri_netraduse.append(titlu)
        if f not in fisiere_netraduse:
            fisiere_netraduse.append(f)
    nume_lista = 'articole-netraduse-in-engleza{}.txt'.format('-CU-PYTHON' if CU_PYTHON else '')
    cale_lista = os.path.join(FOLDER_SCRIPT, nume_lista)
    with open(cale_lista, 'w', encoding='utf-8') as fh:
        fh.write('\n'.join(titluri_netraduse) + ('\n' if titluri_netraduse else ''))
        fh.write('\n' * 4)                     # 4 randuri goale intre sectiuni
        fh.write('SPECIFIC_FILES = [\n')
        fh.write(',\n'.join("    '{}'".format(x) for x in fisiere_netraduse))
        fh.write('\n]\n')
    print('Lista articolelor netraduse ({}): {}'.format(len(titluri_netraduse), cale_lista))


if __name__ == '__main__':
    main()
