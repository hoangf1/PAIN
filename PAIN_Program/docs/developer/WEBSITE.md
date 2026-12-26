# The methodology website

Six linked pages about the recreation, built from the repository's Markdown: each page lifts named sections from the
documents, so no text is written twice and nothing on the site can drift from them (six pages since 2026-12-10; one
read-through page before).

## Build it and open it

From the repository root:

```
julia --project=PAIN_Program/PAIN.jl PAIN_Program/site/build_site.jl
```

That writes the six pages to `PAIN_Program/site/out/` and opens `index.html` in your browser. No server and no network: open the file
again whenever you like, or hand the `out/` folder to someone else. The built page is kept in git (author
2026-12-10), so the repository always carries a page to release: rebuild and commit `site/out` whenever the documents
it lifts from change. Its links to the documents point at their GitHub copies (read from the git remote), so a reader
with only the folder can still open them.

**Online:** <https://hoangf1.github.io/PAIN/>. The workflow `.github/workflows/pages.yml` publishes `site/out` to GitHub
Pages on every push to `main` that changes it (Pages source: GitHub Actions, set 2026-12-10). It uploads the folder
as committed and builds nothing, so the online page is always the last committed build.

| Flag | What it does |
|---|---|
| *(none)* | Build, then open `index.html` in the default browser |
| `--no-open` | Build only |
| `--out DIR` | Build somewhere other than `PAIN_Program/site/out` |

## What is on the pages

| Page | Sections | Lifted from |
|---|---|---|
| Introduction (`index.html`) | Start here (what PAIN is, what this recreation is, how it is checked, where it stands); table of contents; the documents behind it | `site/content/introduction.md`; the counts from the case snapshot |
| Getting started | Installation; first run; glossary; references; if something fails | the repository's `README.md` Steps 0–6 (the program window first, the tests and smoke checks as optional checks), the Julia prompt and "If something fails"; `docs/guide/GLOSSARY.md` and `CASE_ID_GLOSSARY.md`; `references/SOURCES.md` (every report, with its official copy) |
| User guide | Open the window; enter the inputs, stage by stage (a picture of each input tab and its inputs with what each is, its unit, default and source); run and read the results (a picture of each page, the run-status box); a pointer to the Aircraft comparisons page; reading a validation case | `site/content/user_guide.md` (the steps); `docs/figures/gui/*.png` (the pictures, made by `PAIN.jl/scripts/run/capture_gui_guide.jl`); `docs/guide/INPUTS_AND_SETTINGS.md` (each tab's rows of the inputs table: what it is, unit, default, source); `README.md` "The program window" (the pill table); `docs/guide/WALKTHROUGH.md` part 2 |
| Methodology | The pipeline at a glance; stages 1–8, each with its flowchart, what it does, its key equation, its chain, its claim, its step-by-step equations with their sources, the run on NASA's test article where it shows that stage (grid, blocking, modes, Eq. 8), and the cases with a verdict on it (each a link to its card); what this does not claim | `docs/METHODOLOGY.md`, `docs/guide/flowchart.md`, `docs/guide/WALKTHROUGH.md` part 1, `CASE_RECORDS.md` chain spans |
| Validation | What counts as proof (in words: how close to NASA's PAIN, or to a measurement; the grades table stays in the Methodology); where it stands (with the coverage chart of every case with a verdict); against NASA's PAIN and against measurement, each opening with the coverage chart of its own cases only (drawn by the build from the recorded snapshot) and its cards in the chart's order; validation conclusion: the tool, NASA's PAIN and the measurement side by side; why each case is not met; verdicts reached after a change; a pointer to the Aircraft comparisons page | the case snapshot and figures; `docs/validation/results/three_way_comparison.csv`; `docs/VALIDATION.md` |
| Aircraft comparisons (author 2026-12-20: "it should have its own separate page") | Which carry a verdict; the ATR 72-500 (and what lining would match the measurement); the Dash 8 Q400 (prediction against NIOSH's cabin measurement and an estimate with its noise suppression off); the Merlin IVC's flight run 10 (met against NASA's PAIN; the measurement as information); the Dornier Do728 ground test (a sensitivity study, no verdict); each with a button to its full example page; the Commander 695A (its two cards, a link to its page); what they say together | `PAIN.jl/examples/{atr72_500,q400,merlin_ivc,do728}/results.json`; `docs/history/reports/aircraft_comparisons_2026-12-20.md` section 1; the case snapshot |
| Limitations (author 2026-12-21: "maybe limitations somewhere that includes other limitations that the tool currently has") | What it predicts; how far it has been shown right; the propeller source at turboprop size; real aircraft; airfoil data: when XFOIL is not needed (the study of 2026-12-21); open issues | `docs/LIMITATIONS.md` |
| Roadmap | Where it stands; next, and why; open questions; decided not to do, and why; history | `docs/ROADMAP.md` |

The example pages (`PAIN.jl/examples/{atr72_500,q400,merlin_ivc,do728}/index.html`, each written by its folder's runner
with the shared `examples/example_page_common.jl`) are copied to `out/examples/`, with a link back to their section of the
Aircraft comparisons page and the site's light/dark choice.

**Search across the pages.** The browser's own find (Ctrl+F) looks only through the page that is open, so every page
has a search box in the top bar (the / key goes to it). The build writes `out/assets/search-index.js`: the visible
text of every page built with the site's frame, cut at each section, subheading and case card, without equations,
diagram sources or scripts. The box loads it the first time it is used and lists every place that holds all the words
typed, with the words marked in a short extract. Choosing one opens that page at that place with the words marked
(the whole phrase where the page holds it); the bar at the bottom steps through them or clears them. It is a script
rather than a JSON file so the search also works with the pages opened from the disk. The ATR example's copied page is
not searched.

**The Commander 695A page** (`commander-695a.html`, 2026-12-10) is built like the six pages but sits outside the main
list; the Validation page's aircraft section links to it. It is lifted from `site/content/commander695a.md` (what it
is, whether anything was tuned, the sources), the case file `PAIN.jl/examples/commander695a_cr178004.json` (the printed
and the assumed inputs), `CASE_RECORDS.md` and the recorded snapshot (the four comparisons and their figures).

**Validation is split in two.** Being close to NASA's PAIN shows the tool does what PAIN does; it does not show the
tool is right. So the cases compared with NASA's printout and the cases compared with measurement are shown apart, and
where NASA printed both its prediction and the measurement for the same points (CR-172428's test article, two runs,
and the Merlin IVC's flight run 10, added 2026-12-21),
the three are put side by side with the gap between each pair. That table is recorded by
`PAIN.jl/scripts/run/write_three_way.jl`; it gives no verdict of its own.

**The window's pictures** on the user guide are taken by the window itself, offscreen, on the built-in project. Take
them again when the window changes (it runs the project twice, a few minutes), then rebuild:

```
julia --project=PAIN_Program/PAIN.jl PAIN_Program/PAIN.jl/scripts/run/capture_gui_guide.jl
```

**Each case card** (2026-12-22, author: "for each validation case to link to its own html keep the short overview")
gives the case's short name, its title, a plain overview, its coverage (the stages it runs), its source (as text, with "see the source pages", a link to its page's pictures),
its criterion as a short list of quantity and bound with its pass rule, its results and its figure, then the
source itself as pictures (the report's pages, or the digitizing overlays), each opening in the site's own viewer, with
its case ID below. Nothing on a card links outside the site (author 2026-12-22: "youre sending me straigt to a external
link"); the official copy of each report stays on the case page's references, as the citation. **Details** opens the case's own page, `case_<short name>.html`: an overview with the
stages it runs; what is compared; the criterion, where its bound comes from and what an error of that size does further
down the chain (an explanation added after the results, which changes no criterion); the equations of each stage it runs
through (the Methodology's key equation and step-by-step equations); the source, as pictures of the report's pages
(`docs/figures/sources/`, or the digitizing overlays under `data/`); and its references. The words are in
`site/content/validation_cases.toml`, one table per case with a verdict; the build stops if one is missing. The
numbers, criteria and verdicts come from the record as before.

**The contents panel on the left** lists every page: the page being read is open to its sections, each section with
subheadings drops down to them, and the section being read is highlighted and opens by itself. **☰ Hide contents** in
the top bar hides the panel for more room (the browser remembers it). The top bar holds only that button, the site
name and the light/dark switch, so nothing is listed twice.

### What is deliberately left out

**Only cases with a met / not-met verdict get a card** (and the two Commander 695A cases, marked "no verdict", in the
real-aircraft section). The rest of the register verifies that the code does what it says, which is not the same as
showing the method matches reality; those stay in `docs/validation/CASE_RECORDS.md` and `docs/validation/NO_VERDICT_CASES.md`.

### Reading it

**Equations** are LaTeX, rendered by MathJax (SVG output, so no font files and no network). They live in
`METHODOLOGY.md` as `$...$` and `$$...$$`, which GitHub renders too, so the page and the document cannot disagree.
Julia's Markdown turns `$`, `{` and `}` into HTML entities, so the generator lifts the maths out before parsing and
puts it back as MathJax delimiters.

**Claims** are shown as callouts: the `Claim: ...` grade line becomes the heading and the body is broken at the bold
run-ins the author already wrote. No words are changed — only where the paragraph breaks. A claim longer than about
ten lines collapses behind *Show the whole claim*.

**Any figure or diagram fills the window when clicked** (Esc or a click closes it). Diagrams are cloned as SVG, so
they scale instead of pixelating.

**Light and dark mode.** The page opens in the computer's light/dark setting. The button at the right of the page bar
("Dark mode" / "Light mode") switches it in place, diagrams redrawn in the new colours, and the browser remembers the
choice. The case figures keep their white background in both modes.

### The stage flowcharts

Each stage's diagram is generated from the `**Chain span:**` fields of `docs/validation/CASE_RECORDS.md` — the
same fields the coverage chart reads (Phase 147b, 2026-11-10) — so the picture cannot drift from the chart. The nine
chain stages run left to right; the ones this stage covers are highlighted and carry the met / not-met count of the
cases that end there. A case is shown under the stage of the last chain stage it reaches; a case that runs from the
skin field or earlier to the interior tones or later is shown under *end to end*. The whole-program diagram at the
top is `flowchart.md` §1.

## What the build does and does not do

It **renders** the documents and the **recorded** case snapshot as they stand on disk. It runs no validation case,
computes no result and fixes no criterion, so building the site can never change a verdict. The verdicts shown are
the ones in `docs/validation/results/case_error_summary.csv`, each with its own run date.

To refresh what the page shows:

| To update | Run (in `PAIN_Program/PAIN.jl`) |
|---|---|
| A case's verdict, error line and figure | `julia --project=. scripts/run/regenerate_case_figures.jl CASE_ID` |
| The whole case snapshot | `julia --project=. scripts/run/write_case_error_summary.jl` |
| The walk-through's numbers and figures | `julia --project=. scripts/run/write_walkthrough.jl` |
| The three-way table (tool, NASA's PAIN, measurement) | `julia --project=. scripts/run/write_three_way.jl` |

Then rebuild the site. To run a case live instead, use the GUI (`scripts/run_gui.jl`): its Validation tab runs the
same functions (a click on a Coverage row opens the case there), and its run-status box says whether what you are looking at
is a fresh run or the recorded snapshot.

## Adding or moving a stage

`STAGES` in `build_site.jl` is the whole structure: each entry names the chain stages it covers and the
`METHODOLOGY.md` headings its prose comes from. A renamed methodology heading needs its entry
updated — the build warns (`METHODOLOGY section not found`) when a heading no longer resolves.

## Layout

```
site/
  build_site.jl        the generator (stdlib Markdown, JSON3 from PAIN.jl's environment)
  content/
    introduction.md    the "Start here" text (the only text written for the site)
  vendor/
    mermaid.min.js         vendored so the diagrams render offline
    mathjax-tex-svg.js     vendored so the equations render offline
  out/                 generated; kept in git
    index.html, getting-started.html, user-guide.html, methodology.html, validation.html, aircraft.html,
    limitations.html, roadmap.html, commander-695a.html
                       the pages: all text, CSS and JS inline
    examples/atr72_500.html, q400.html, merlin_ivc.html, do728.html
    assets/
      mermaid.min.js
      mathjax-tex-svg.js
      img/             the case figures the page shows
```

Each page carries all its text itself; the figures and the diagram renderer sit in `assets/` beside it. Keep the
folder together when you move or share it.
