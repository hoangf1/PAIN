## The project: PAIN_Program (the PAIN recreation, formerly rea-work)

Cabin_Noise (the low-fidelity cabin noise tool) was removed on 2026-11-30 at the author's request; it is in the git history before that date. Its two reference reports were moved to PAIN_Program\references.

## Rules for all code in this repo

No calibration that makes a test pass by construction: never fit, scale, tune, select or clip any parameter, input, polar, option, sign or digitized value using the data a test case is compared against, and never compare a calibrated path with the data it was calibrated to; pass criteria are fixed and dated before the comparison. Labels (author 2026-12-01, ISSUE-051): a value fitted to or selected by the compared data makes the result **calibrated**, never a pass; a real fix that was found by comparing with the case's own data makes it **fixed using its own data**, with no verdict, and a held-out case must carry the verdict; a criterion written after the result was seen is marked **criteria set after results**; a fix that rests on the sources or a code defect, made after a failed run, needs no label (the first result stays on record). "Post-hoc" is not used as a label; in records before 2026-12-01 it means a re-run after the result was known, unless it says calibrated.

Add a test or a validation case only if it helps (author 2026-11-10): it must answer a question that no existing test or case answers, and it must fail if the behaviour were wrong. A validation case, in addition, runs the code as shipped, has every input printed or measured, can carry a verdict under its project's rule, has an outcome that cannot be told in advance from the existing cases, and rests on data whose own scatter or reading error is clearly smaller than the tolerance. A variant or a sum of an existing case is a row of that case, not a new case. A diagnostic that answers one question is a script whose result goes in a report: it is not registered as a case and gets no test that asserts its outcome, and once the question is answered its runner is removed and the report kept. Do not add a file, document section or figure that repeats what another already holds.

No silent fallbacks to constants (author 2026-12-22): a missing physical input (flight speed, air properties, blade shape or thickness, structure, lining) must never be replaced by a constant without saying so. A required input that is missing is an error naming the field. A documented default for an optional or numerical setting is allowed only if the run lists it in its warnings and provenance. A new or changed default gets a test that removes the input and checks for the error or the listed default.

Before a code change is accepted or built on, whoever made it (any agent or session):
1. Diff: review every changed file; revert any edit outside the files the task names.
2. Rules: confirm no criterion, tolerance, reference/digitized data file, recorded result or fitted parameter changed unless the task named it, and that any re-stated check carries a dated label from the rule above (calibrated, fixed using its own data, or criteria set after results).
3. Run: run the affected checks (listed below) and read the output.
4. Numbers: spot-check reported numbers against the recorded results (PAIN_Program\docs\validation_reports\case_error_summary.csv and the reports in PAIN_Program\docs\history\reports).
5. Docs: confirm the project's documents listed here were updated for the change.
6. Substance: for every new or changed test, confirm it would fail if the behaviour were wrong (no test that compares a function with itself or passes by construction); for physics changes, confirm the change has the intended physical effect.
7. Labels: check that every user-facing label, unit and verdict text says what the number is (criterion vs no criterion, units from the case's own definition).
8. Before commit: run /code-review on the diff and fix or explicitly skip each finding; no stray helper scripts, regenerated figures, or machine-specific paths remain; tests write only to the temp output dir.
A failed check is fixed before the next task starts; one writer at a time on the checkout, counting every agent and Claude session.

## Working through phases and issues (author 2026-11-11)

Continue through the open phases and issues without asking for permission until all are done. The author is away: decide as the author does (a verdict only when every input is printed or measured in a valid source; no tuning; criteria fixed and dated before any comparison; anything outside the task becomes an issue ticket), and record each decision as decided under this authority, with its date.

Compact the context after every phase or issue: close it, update the documents, commit and push first, so nothing is lost. Claude cannot run /compact itself; automatic compaction does it, so each closing must stand on its own (what was done, what is open, the next item).

## PAIN_Program

For every PAIN code change update all documents:
README.md (the repository's front page; the only README since 2026-12-18)
PAIN_Program\docs\guide\flowchart.md
PAIN_Program\docs\history\IMPLEMENTATION_PLAN.md
Once task is completed mark as done and move the completed phase to the bottom of PAIN_Program\docs\history\COMPLETED_PHASES.md with the rest of the other phases (its queue row to that file's §3); IMPLEMENTATION_PLAN.md keeps only the rules, the open queue and the references.
Issue tickets: PAIN_Program\docs\history\ISSUES.md. Dated reports: PAIN_Program\docs\history\reports (the figures and the recorded snapshot stay in PAIN_Program\docs\validation_reports). docs\ holds the current documents, docs\history\ the project's record (ISSUE-058, 2026-12-17).
PAIN_Program\docs\METHODOLOGY.md
PAIN_Program\docs\validation\VALIDATION_GUIDELINE.md (the criteria)
PAIN_Program\docs\validation\CASE_RECORDS.md (one record per case; split from the guideline 2026-11-11, Phase 148)
Cases without a verdict (information, verification, diagnostic re-runs, displays) stay off the validation map; PAIN_Program\docs\validation\NO_VERDICT_CASES.md lists them and is regenerated with the status page PAIN_Program\docs\VALIDATION.md (scripts\run\write_case_error_summary.jl or regenerate_case_figures.jl).

A PAIN validation case is meaningful, and may carry a met / not-met verdict, only if it (E) compares with experimental data, or (P) checks that the code works exactly like PAIN: given PAIN's own inputs (from PAIN's sources: CR-3813, the User Manual, CR-172428 and the reports they cite for their data) or experimental inputs, it reproduces what PAIN printed. A check against anything else (an analytic limit, a law, a different method or report, a property of a printed table, internal consistency) is verification: it may stay as an information case (no verdict) or a unit test, never a verdict on the validation map (rule 2026-10-29, Phase 82; list in PAIN.jl\src\validation_cases.jl INFORMATION_ONLY_CASES). A case that runs a program form or option that is not what the tool ships (for example CR-3813's printed form) has no verdict and stays off the coverage map, whatever its result (author 2026-11-09; wording approved 2026-11-10, Phase 136c; list in DIAGNOSTIC_CASES).

PAIN checks (step 3): code in PAIN.jl\src or test: only the affected testsets, never the whole suite (author 2026-12-16, when the full `Pkg.test()` took over an hour; about 13 min since 2026-12-20). From PAIN_Program\PAIN.jl, name them by a substring of their titles: `julia --project=. -e "using Pkg; Pkg.test(test_args=[\"GUI input\", \"trim\"])"` (case-insensitive; an empty list runs everything). Find the affected testsets by searching `test\runtests.jl` and `test\unit` for the changed functions and files. Validation cases a change touches are re-run one by one (`scripts\run\regenerate_case_figures.jl <ID>`), not all. Run the whole suite only when the author asks for it. GUI code: scripts\smoke\smoke_gui_model.jl and scripts\smoke\smoke_qml_load.jl, plus a look at the window.
