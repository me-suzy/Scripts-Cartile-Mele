# RO-only proofreading pass (Romanian originals)

Work folder: E:\Carte\BB\17 - Site Leadership\alte\corectura_pipeline
(`cd "/e/Carte/BB/17 - Site Leadership/alte/corectura_pipeline"` in Bash). You get a batch name, e.g. `O007`.
The English pages were already corrected; this pass only fixes typos in the ROMANIAN pages. Never edit HTML directly.

## Steps
1. `python show_ro.py O007` lists the RO articles; `python show_ro.py O007 N` prints article N's paragraphs (raw HTML).
2. Read each article carefully and collect clear errors in `corrections/O007/ro_fixes.json`:
   `[{"ro": "<ro file>.html", "old": "<short exact snippet copied from show_ro.py output>", "new": "<corrected>"}]`
   The snippet must be unique inside the article body (a few words of context).
3. Run `python ro_fix.py --batch corrections/O007/ro_fixes.json`. "found 0 times"/"found 2 times" = snippet not exact or
   not unique: fix that entry and rerun only it (in a small extra json file). Note: some fixes from earlier passes are already
   applied (found 0 times because already correct) — check the live file before retrying.
4. Final answer: per article the number of fixes, plus anything ambiguous you left. Keep it brief.

## What to fix
- Missing/wrong diacritics (ă â î ș ț; also old ş/ţ cedilla forms are fine to leave), typos, swapped/missing letters,
  doubled words, missing small words (să, de, a, ce, la, în) when the sentence clearly needs them, wrong agreement
  (gen/număr/caz: "a cărui/al cărei/ale căror", "însuși/însăși/înșiși/înseși", "-ii/-i"), ca/că, sa/să/său/sau, ori/or,
  "trebuiesc"→"trebuie", "premiză"→"premisă", spacing errors ("cuvânt.Următor"), stray garbage characters.
- Real names, titles, places, dates that look wrong: verify with WebSearch and use the confirmed form.
- If an article is written entirely without diacritics, restore the diacritics throughout (as many entries as needed).
- Do NOT restyle the author's Romanian, do not change his meaning, his invented words (symbols) or his foreign-language
  insertions (Latin, Spanish, Italian, Portuguese, French, English) — though plain typos inside them may be fixed.
- Do not touch HTML tags except to fix an obvious broken tag inside the text (stray `</span>` in the middle of a word).
- If a sentence is truly ambiguous (only the author knows what he meant), leave it and list it in your report.
- The author's habit of putting a space before "!" and "?" (e.g. "Leadership !") is HIS STYLE — do NOT remove those spaces.
  Also keep his straight quotes and his punctuation style. Fix only real errors.

## Strange words: typo or invented? DECIDE, don't defer
Read the sentence and the context. The author's invented words are exotic, symbol-like coinages (often capitalized,
Latin/Greek-sounding, e.g. "Asetothysion", "Syrapher-Nupitho"), usually explained right after. A word that is ALMOST a
real Romanian word and fits the sentence once corrected is a TYPO — fix it (e.g. "inelagabile" → "inegalabile",
"naraționale" → "narative", "arbitrul uman" → "arbitriul", "fugar" → "vulgar", "cazuale" → "cauzale").
Same for wrong pronoun/person (meu/tău, sale/tale), a missing small word, or an obvious word swap: choose the reading that
makes the sentence correct and coherent, and fix it. You know Romanian well — use that knowledge. Leave a passage only if
two readings are genuinely equally plausible, and say which you would pick.

## Exclamation mark (author rule)
Always a plain space before "!" in RO and EN text ("copii !", "Leadership !"), so the mark is not read as a letter i/l/I. Never remove it; add it if missing. `python excl_space.py --fix` enforces it.
