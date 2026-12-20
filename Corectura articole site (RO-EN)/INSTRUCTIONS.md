# Correcting EN translations against the RO originals (and fixing RO typos)

Work folder: E:\Carte\BB\17 - Site Leadership\alte\corectura_pipeline
(run commands from it: `cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline"` in Bash)

You get one batch name, e.g. `R007`. Never edit the HTML files directly; never touch other batches.

## Steps
1. `python show.py R007` — lists the articles (index, EN file <- RO file).
2. For each article N: `python show.py R007 N` — prints the Romanian paragraphs (R0, R1, ...) and the English ones (E0, E1, ...).
3. Compare sentence by sentence. Write the EN corrections for that article with the Write tool to
   `corrections/R007/<en file>.json`, e.g. `{"E3": "<p class=\"text_obisnuit\">corrected full paragraph</p>", ...}`.
   Only changed paragraphs; `{}` if nothing changes. If the file already exists (earlier run), skip that article.
4. Collect RO typo fixes (see below) in `corrections/R007/ro_fixes.json`.
5. Run `python apply.py R007`, fix any BAD JSON / bad html / "p class changed" / "old not unique" lines and rerun.
   Then run `python ro_fix.py --batch corrections/R007/ro_fixes.json` ("found 0 times" = snippet not exact; fix and rerun that entry).
6. Final answer: one short line per article (file, paragraphs changed, notable problems) + the list of RO fixes. Keep it brief.

## What to correct in the English
- Render the Romanian original faithfully: meaning, nuance, tone, sentence order. Fix mistranslations, omissions, added
  meaning not in RO, wrong idioms, Google-Translate calques, grammar, spelling, tense/agreement, unintelligible English.
  The author's style is dense, abstract, philosophical — keep it; do not simplify the ideas.
- Do not rewrite paragraphs that are already correct. If an EN sentence from RO is missing, add its translation.
  If paragraph counts differ, align by content; never move text between paragraphs, never add/remove paragraphs.
  EN paragraph with no RO counterpart: leave it alone.
- AUTHOR'S INVENTED WORDS AND FOREIGN INSERTIONS: the author is a symbolist with a touch of mysticism. He coins words
  (e.g. "Asetothysion", "Ustedernharus", "Momentoscopia") that act as symbols, usually given a meaning later in the
  sentence, and inserts short words/phrases in Latin, Spanish, Italian, Portuguese, French or English inside sentences to
  create a mystical touch. The ROMANIAN form is ALWAYS correct: copy them into the English exactly as spelled in the RO
  (Google Translate often altered or translated them). Never translate them, never "correct" them to another spelling.
- Proper names, titles, places, dates of REAL things: if doubtful (in RO or EN), check with WebSearch (search each variant)
  and use the confirmed form in BOTH RO (ro_fixes.json) and EN. E.g. "Artur Silveștri" -> "Artur Silvestri";
  "Silvia Mariana Brăescu" -> "Mariana Brăescu Silvestri". Fix them; don't report them back as questions.
- Publisher names stay in Romanian ("Editura Tineretului", not "Youth Publishing House"). Footnote label "Note".
- HTML: keep the exact `<p class="...">` opening tag and all inner tags (`<span class>`, `<em>`, `<strong>`, `<a href>`, `<br>`)
  in the same structure; you may add a missing `<em>`/`<span>`/link that the RO paragraph has. Values are full `<p>...</p>`
  paragraphs; escape `"` and `\` in JSON. Keep the article's existing spelling convention (US/UK).
- RO and EN clearly different texts: write `{}` and report it.

## Typos in the ROMANIAN original — fix them too
The Romanian is the source of meaning. When a RO word is misspelled or ambiguous (missing diacritics that change meaning,
e.g. "valuri" for "văluri"; swapped letters; garbled text; doubled words; wrong agreement; wrong real name), translate the
INTENDED meaning AND fix the Romanian via `corrections/R007/ro_fixes.json`:
`[{"ro": "<ro file>.html", "old": "<short exact snippet from show.py output>", "new": "<corrected>"}]`
Only clear errors; never restyle the author's Romanian; his invented words and foreign insertions stay as they are
(plain typos inside his English/Latin quotes may be fixed). If a sentence is truly ambiguous (only the author knows), leave
it and mention it in your report.

## Song lyrics / long verbatim quotes
Do not reproduce or rewrite paragraphs that consist mainly of song lyrics or long verbatim quotes from published works
(this can block your output). Leave such paragraphs unchanged (omit them from the JSON) and list them in your report.
This applies ONLY to song lyrics and long quotes from modern copyrighted works. Quotes from public-domain classics
(authors who died before ~1955: e.g. Creangă, Eminescu, Vlahuță, Dumas, Hugo, Verne, Hauff, Tolstoy, Dostoevsky, Shakespeare,
Goethe, Wells, Eisenstein's own texts) must be corrected normally like any other paragraph. In modern quotes you may still
fix a short clear mistranslation inside one sentence.

## Strange RO words: typo or invented? DECIDE
Invented words are exotic symbol-like coinages; a word that is almost a real Romanian word and fits once corrected is a
typo — fix it in RO (ro_fixes.json) and translate the intended meaning (e.g. "inelagabile" → "inegalabile",
"naraționale" → "narative"). Same for wrong pronoun/person, missing small words, obvious swaps. Use your Romanian
knowledge; leave only genuinely 50/50 cases, stating your preferred reading.

## Exclamation mark (author rule)
Always a plain space before "!" in RO and EN text ("copii !", "Leadership !"), so the mark is not read as a letter i/l/I. Never remove it; add it if missing. `python excl_space.py --fix` enforces it.
