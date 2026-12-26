# Open issues

Known problems in the PAIN validation record that are not yet fixed. Each entry: status, what is wrong, evidence, affected cases, and the proposed action. Nothing here changes a recorded verdict until the action is done and dated.

## Index

Two lists, newest first in each. **Not assigned to a phase**: issues to act on or to hold, each waiting for the author's decision on what to do. **Assigned to a phase**: the solution is a phase of `IMPLEMENTATION_PLAN.md` (Phases 135–151); the entries follow in the same order below. Issues 001–014 were recorded first and answered on 2026-11-09; 015–029 were found on 2026-11-09 from the chain coverage chart; 030–033 on 2026-11-10 from the review of the eight not-met cases left on the chart; 034 and 035 on 2026-11-10 during Phase 136; 036 and 037 on 2026-11-10 during Phase 137.

### Not assigned to a phase

| Issue | Subject | Kind | State |
|---|---|---|---|
| 065 | A cabin input a project leaves out takes NASA's test-article value (listed, with a warning): should it be an error? | Code, decision | open 2026-12-26: waits for the author (GitHub #22) |
| 064 | CR-172428 page numbers: some figure references point at the wrong PDF page, and some labels give the PDF page as the printed one | Docs, code | closed 2026-12-22: all made consistent (labels printed, links PDF) |
| 063 | Dash 8 Q400: the first tone is about 18 dB above the measured band and about 7 dB above the estimate with the suppression off, whose added-back reduction already includes its vibration absorbers | Docs, diagnostic | closed 2026-12-21: diagnosed from the study rows and five structural runs (at most 2.4 dB each), cause not established; the pages no longer put the rest down to absorbers and synchrophasing |
| 062 | Q400 example: the blade-element solution at the stand-in blade's root station is not physical (no through-flow, angle of attack about 95 deg) | Code, diagnostic | closed 2026-12-21: the Prandtl hub loss next to the hub leaves no propeller-branch root; every aircraft run now flags such stations (`blade_station_check`); results unchanged |
| 061 | ATR 72-500: the first tone is about 23 dB above a Class 1 measurement of it, after the cabin damping | Code, diagnostic | closed 2026-12-21: diagnosed, cause not established; no single assumed input gives more than 4.1 dB; inputs not found |
| 060 | ATR 72-500 and Dash 8 Q400: the first propeller tone is predicted about 12 dB above the measurement | Code, diagnostic | closed 2026-12-21: mainly the cabin damping; the examples take a measured cabin's damping (option b) |
| 059 | Three cases cite a report that was never written (`README.md`, `polar_display_r996.md`, `polar_display_pereira.md`) | Docs | closed 2026-12-20: option 1, each points at its real record (`COMPLETED_PHASES.md` §8dn) |
| 058 | The repository is hard to find one's way in: stale README, current and historical documents mixed, one-off scripts and logs kept | Organisation, docs | closed 2026-12-17: all four decisions done (`COMPLETED_PHASES.md` §8dl) |
| 057 | NASA's deck ends at 5000 Hz, but the 5 kHz band's exact centre is 5039.7 Hz: the lining is not defined across the top default band | Code, decision | closed 2026-12-16: read per band (option 1) |
| 053 | The skin grid's length is fixed by the user; nothing checks that it covers enough of a long cabin | Code, decision | closed 2026-12-16: a check after each run (option 2); ATR 72-500 grid holds (2026-12-17); option 1 added opt-in 2026-12-21 (`grid_auto_grow`) |
| 054 | Case IDs do not say which report they come from or what they are compared with | Code, docs | done 2026-12-16: all 101 renamed |
| 055 | The user guide starts with the method, not with how to use the program window | Docs, site | closed 2026-12-10 |
| 056 | Every run scales the computed outside field to NASA's Table 8 peaks unless a project turns it off | Code, decision | closed 2026-12-16: off by default (option 1) |
| 052 | CR3813_APPD_SOLVER_VS_TABLED1's 32/32 rests on a floor form chosen by matching Table D-1, the data it is compared with | Verdict, decision | closed 2026-12-01: CR3813_APPD_SOLVER_VS_TABLED1 carries no verdict (calibrated); CR172428_MERLIN_STRUCT_MODES_VS_PAIN keeps the structural verdict |
| 051 | "Post-hoc" is used for two things: a re-run after the result was known (timing) and a calibrated result; several labels say the wrong one | Labels, decision | closed 2026-12-01: new labels applied (calibrated, fixed using its own data, criteria set after results); no verdict changed by it |
| 050 | SAE 830733 (a Commander 695 turboprop in flight, three propellers) is not read: it may print the blade or structure the four AC_C695A cases lack | Data | closed 2026-11-24: the author cannot get the paper; inputs could not be found |
| 049 | NACA Report 1377 ground rows: computed static thrust 1.6–1.8 times the printed thrust at part power, and the higher harmonics behind the disk fall off much faster than measured | Investigation | closed 2026-11-23: cannot be tested on these data (printed power is a power-curve setting, no thrust instrument is listed, the report flags extraneous noise); a stated limit |
| 047 | The Report 996 section files differ from the published NACA 16-series sections (eight of ten, by up to 14 % in thickness and 30 % in camber) | Input, decision | closed 2026-11-22: sections regenerated from the published definitions, polars and Report 996 cases re-run post-hoc (author: re-run); no verdict changed |
| 048 | NACA Report 1377 in flight: the code is a median 6 dB above the measured harmonic levels at the boom microphone, also where its thrust matches the printed thrust | Investigation | closed 2026-11-23: inputs could not be found (no second distance; TN 3417 and TN 4068 are superseded by Report 1377, same microphone); the ground diagnostic leans to the flight-only causes, not established; a stated limit |
| 046 | Turboprop viability: no forward-flight propeller case at turboprop size and tip Mach with the blade printed | Validity, data | closed 2026-11-22: Report 1377 compared once (Phase 156b), no verdict by the input rule, not registered; the limit is stated (156c); the level difference is ISSUE-048 |
| 045 | Turboprop viability: the Merlin IVC's measured cabin levels in flight (CR-172428 Table 23) are not compared; CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN's label is stale | Validity, data, code | closed 2026-11-15: CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN met 15/15; the measured comparison is information only |
| 044 | The Report 996 blade input: blade root at 0.271 R and the tabulated tip twist, where the NACA figures print less tip pitch (and, for Report 1012, the spinner at 0.331 R) | Input, decision | closed 2026-11-14: Phase 154 done, no verdict changes |
| 043 | Forward-flight loads: the computed thrust and power curves lie about 3 % higher in advance ratio than Report 1012's | Investigation | closed 2026-11-14: mostly two inputs that differ from Report 1012 Fig. 2 (blade root at the spinner, tip twist); a 1–1.5 % remainder is unexplained |
| 042 | Forward-flight thrust and power of the Report 996 blade (NACA Report 1012): a second test of the blade loads | Validity, data | closed 2026-11-14: compared once, no verdict (input rule); not registered as a case |
| 041 | Held-out test of the ISSUE-032 fix: the Merlin IVC loss factors of CR-172428 App. C | Validity, data | closed 2026-11-12: CR172428_MERLIN_WALL_ETA_VS_PAIN met 218/221 |
| 040 | The per-stage file layout and the 44 test-only cases (Phase 150b, 150e rest) | Organisation | closed 2026-11-12 |
| 039 | CR172428_MERLIN_STRUCT_MODES_VS_PAIN: twenty generalized masses differ in the in-plane part, with both signs | Investigation | closed 2026-11-12: no error found; about half are near pairs |
| 038 | The uncertainty budget's nominal sample is not the pipeline's result (structural mode cut-off) | Tests, code | closed 2026-11-12 |
| 037 | The Phase III trim has guessed inputs; cases that use it may carry a verdict they should not | Input rule, investigation | closed 2026-11-12: CR3813_FIGE14_CABIN_LOSS_VS_PAIN carries no verdict |
| 036 | Twelve source functions have no unit test, so the completeness check fails | Tests | closed 2026-11-12 |
| 035 | The summary file and §0 date from 2026-11-02 and do not show the changes since | Record | closed 2026-11-11 |
| 034 | The shipped program form has no held-out test of all its parts; CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN changes only the trim damping | Validity, investigation | closed 2026-11-12: answered, a stated limit |
| 033 | CYL2D at 62.6°: this code rejects NASA's grid where NASA's program solved it | Not met, investigation | closed 2026-11-12: NASA's grid is solved; a common factor of 0.3 % stays unexplained |
| 032 | CR172428_APPB_WALL_ETA_VS_PAIN and CR3813_FIGE14_CABIN_LOSS_VS_PAIN: look for an error in the loss-factor method | Not met, investigation | closed 2026-11-12: error found and fixed (card η_r is η_r^struc only) |
| 031 | Not-met cases where a published prediction misses the same way: a separate look on the chart | Readability | closed 2026-11-12 |
| 030 | NACA996_THRUST_TORQUE_VS_MEAS: the fix needs more measured section data or CFD | Not met | closed 2026-11-14: the inputs could not be found |

### Assigned to a phase

| Issue | Subject | Kind | Phase |
|---|---|---|---|
| 029 | Which of the 43 chart cases to keep; a rule before any new case | Not met, organisation | 135, 150 (closed 2026-11-11; the test-only move is ISSUE-040) |
| 028 | Files named and grouped by phase number; old paths | Organisation | 150 (closed 2026-11-12: paths fixed; case files named by subject, ISSUE-040) |
| 027 | Source loads: XFOIL drag; measured polars unused as input | Not met | 141 (closed 2026-11-11; continued in 030) |
| 026 | High-frequency NR cases: method limit and assumed inputs | Not met | 137 (closed 2026-11-10) |
| 025 | CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN judges a grid rule that was not adopted | Not met | 140 (closed 2026-11-11) |
| 024 | CR172428_MERLIN_STRUCT_MODES_VS_PAIN is two modes short on a file with two misreads | Not met | 142 (closed 2026-11-11: met on the settled file) |
| 023 | CR3813_FIGE14_CABIN_LOSS_VS_PAIN and CR172428_APPB_WALL_ETA_VS_PAIN: the trim loss term | Not met | 139 (closed 2026-11-11; continued in 032) |
| 022 | Code-against-NASA misses classed as a method limit | Not met | 138 (closed 2026-11-10) |
| 021 | Post-hoc verdicts are not marked on the chart | Readability | 145 (closed 2026-11-11) |
| 020 | Points and error text count rows outside the verdict | Readability | 145 (closed 2026-11-11) |
| 019 | No single current statement of why a case is not met | Not met, readability | 135, 145 (closed 2026-11-11) |
| 018 | 27 not-met rows are about 14 comparisons | Readability | 145, 146 (closed 2026-11-11) |
| 017 | Four not-met verdicts are on a superseded program form | Not met | 136 (closed 2026-11-10) |
| 016 | VALIDATION_GUIDELINE.md is 4,566 lines | Organisation | 148 (closed 2026-11-11) |
| 015 | Retire the block validation map | Organisation | 147 (closed 2026-11-11) |
| 014 | CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN not met 5/9 | Not met | 136 (closed 2026-11-10) |
| 013 | Case names and abbreviations unexplained | Readability | 146 (closed 2026-11-11) |
| 012 | README treats the GUI as optional | Readability | 149 (closed 2026-11-11) |
| 011 | Cabin-mode animation does not play | Readability | 151 (closed 2026-11-11) |
| 010 | Coverage rows scattered; group by figure | Organisation | 146 (closed 2026-11-11) |
| 009 | CR172428_LEVELS_VS_MEAS plot labels and comparison target | Readability | 136, 145 (closed 2026-11-11) |
| 008 | CR172428_P68_BLOCKING_VS_PRINTED tests R1, predictions use R2 | Not met | 144 (closed 2026-11-11) |
| 007 | CR3813_FIGE12_BLOCKED_SPL_VS_PAIN 29/31; two max errors on record | Not met | 143 (closed 2026-11-11) |
| 006 | R2 and the circular wall have no criterion | Not met | 144 (closed 2026-11-11) |
| 005 | Too many Markdown files | Organisation | 148, 149 (closed 2026-11-11) |
| 004 | Pereira counts differ across the record | Readability, not met | 135, 141 (closed 2026-11-11) |
| 003 | Fig. 13a recorded as FAIL and PASS | Readability | 135 (closed 2026-11-12) |
| 002 | Report 996 page-12 phase stated three ways | Readability | 135 (closed 2026-11-12) |
| 001 | Report 996 acoustic verdicts run on loads scaled to the measured loads | Not met | 141 (closed 2026-11-11) |

## Author decisions (2026-11-09 and 2026-11-10)

Asked and answered in the sessions of 2026-11-09 and 2026-11-10. Quoted words are the author's. Each decision is carried into the issue and the phase named.

| # | Question | Decision | Issue | Phase |
|---|---|---|---|---|
| 1 | Do the four cases judged on CR-3813's old program form keep a place on the coverage chart? | No. "if there isnt a weight on the validity of the tool should it still be on the coverage map". They become diagnostics; results kept | 017, 014 | 136 |
| 2 | How is a met verdict shown when the case was not met at its first run? | "this needs to be proven that its not circular somehow on the coverage map or somewhere accessible by the reader". An independence record per case, opened from the chart; no record, no verdict | 021 | 145 |
| 3 | Do the three TP-2444 cases keep a verdict on a trim that is not theirs? | No. "if all inputs arent available then it should not have a verdict"; their further use was left to me (see ISSUE-026) | 026 | 137 |
| 4 | Add the causes "old program form" and "unexplained" to the why-not-met table? | Yes, in plain words, on a page that is easy to search and not filled with text. No letter codes | 019, 016 | 135, 148 |
| 5 | May a re-run of CR172428_MERLIN_STRUCT_MODES_VS_PAIN on a blind second transcription carry the verdict? | Yes | 024 | 142 |
| 6 | Does CR172428_P68_BLOCKING_VS_PRINTED stay on the chart? | No. It is the equation written out; it stays as a unit check | 008 | 144 |
| 7 | Add source cases with unscaled loads (Report 996 Figs. 12, 13a, 14; Pereira Figs. 8, 9)? | Yes, with the existing tolerances copied unchanged | 001, 004 | 141 |
| 8 | Build a polar set from the measured TN 1546 sections? | Coverage check first; go on only at half the blade span or more | 027 | 141 |
| 9 | One rule for the chart: a case is shown only if it runs the shipped code, every input is printed or measured, and it is compared with a measurement or with NASA's program output? | Yes, applied to all 43 cases | 015 | 135 |
| 10 | Which phases first after Phase 135? | The not-met cases (136–144), then the chart, then the documents and files | — | — |
| 11 | Retire Cabin_Noise's validation map too? | No, PAIN only for now | 015 | 147 |
| 12 | What supports the band-centre idea for the trim loss term? | 24 or more of CR172428_APPB_WALL_ETA_VS_PAIN's 32 modes within ±25 %, fixed before any run | 023 | 139 |
| 13 | Use the proposed sorting of the 43 chart cases (ISSUE-029)? | "Yes, use it". 18 stay on the chart, 2 go inside CR172428_LEVELS_VS_MEAS, 5 are checked first, 15 become diagnostics, 3 are retired | 029 | 135 |
| 14 | Are the cases without a verdict worth keeping, and how to stop useless ones being added? (2026-11-10) | "you should write the list and put somewhere in claudemd to only create test cases that help". The list for the 111 is in ISSUE-029 and was approved the same day ("Approve the list"); the rule is in CLAUDE.md | 029 | 150 |
| 15 | Plan a phase for NACA996_THRUST_TORQUE_VS_MEAS? (2026-11-10) | No, on hold: "hold off on creating a phase plan as this requires further cfd/digitization" | 030 | — |
| 16 | Is PEREIRA_FIG8_DIRECTIVITY_VS_MEAS's miss a limit of the code? (2026-11-10) | "if we are getting the same results as CFD which is higher fidelity thats just a limitation of the code" | 031 | — |
| 17 | How are CR172428_LEVELS_VS_MEAS and TP1964_NR_CHANGEOVER_VS_MEAS shown? (2026-11-10) | "should be labeled differently on the coverage map" | 031 | — |
| 18 | CR172428_APPB_WALL_ETA_VS_PAIN and CR3813_FIGE14_CABIN_LOSS_VS_PAIN after Phase 139 (2026-11-10) | "there must be something wrong with this function methodlogical wise this needs further investigation" | 032 | — |
| 19 | CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN's cause (2026-11-10) | "i guess it would be both": approximation in this recreation, and unexplained; a ticket of its own | 033 | 135 |

Open for the author when written; all since settled: the CLAUDE.md update list (Phase 148a), the plain titles of the cases (Phase 146c) and Markdown-file deletion (Phase 149a), done 2026-11-11 (`COMPLETED_PHASES.md`); the two questions of ISSUE-031, closed 2026-11-12 (status corrected 2026-11-22). Settled on 2026-11-10 under the author's delegation (`history/reports/phase135_151_decisions.md`): the unscaled loads are shown as a second line on the existing cases, not as new cases (decision 7, Phase 141c); no further held-out printout exists (Phase 136e); R2 on run 10's printed field stays a unit test (Phase 144a).

## Sources found (2026-11-09)

A web search for reports that could settle open questions of these issues. The list, with what each may give and what to check first, is `IMPLEMENTATION_PLAN.md` §2.5 (D-23 to D-31). Two were then downloaded with the author's go-ahead and read in part the same day: CR-165869, which prints the cabin grid rule that Phase 111 could not find (ISSUE-025), and CR-159668, whose measured blocking data are too scattered to judge a case on (ISSUE-006). The others were not downloaded; what is said about them comes from catalogue records and abstracts. Two findings came from PDFs already in `references/`: TP-2444 p. 8 prints its trim lining (ISSUE-026), and TN 1546 holds 24 sections of which three are digitized (ISSUE-027).

---

## ISSUE-041: Held-out test of the ISSUE-032 fix: the Merlin IVC loss factors of CR-172428 App. C

**Status:** closed 2026-11-12 (Claude, under the author's authority of 2026-11-11; report `history/reports/issue041_merlin_loss_factors.md`). The column was transcribed after the criterion below was committed (d0f6a07), in two passes, 8 against 0 settled by glyph shape against the page's known digits. New case `CR172428_MERLIN_WALL_ETA_VS_PAIN`, one run: **met, 218/221** within ±25 % (median 8.3 %). The form before ISSUE-032 gives 64/221 on the same modes, so the test separates the two. Was: open, not assigned to a phase. Recorded 2026-11-12 while closing ISSUE-032, by Claude, under the author's authority of 2026-11-11 ("fix all the issues"; "make decisions logically like i do").

**Why.** The ISSUE-032 fix (a card structural loss factor is η_r^struc; radiation is added) was located with App. B's η_r′, so CR172428_APPB_WALL_ETA_VS_PAIN cannot test it. CR-172428 App. C prints a LOSS FACTOR column beside the Merlin IVC's 221 structural modes (PDF pp. 223–226), from a different deck (App. D, flight run 10: η_r = 2/f per band, its own trim). It has not been transcribed.

**Steps.**
1. Fix and date the criterion before any value is read: η_r′ of this code within ±25 % of the printed loss factor for at least 75 % of the listed modes (the CR172428_APPB_WALL_ETA_VS_PAIN tolerance; a count rule because the twenty near-pair modes of ISSUE-039 may differ in shell share).
2. Transcribe the LOSS FACTOR column blind (as Phase 142: tiles of that column only, two passes, disagreements read at 600 dpi), without this code's values in view.
3. One run. A case that carries a verdict under the (P) rule if every input of run 10's deck is printed (it is: App. D pp. 229–237).

## ISSUE-040: The per-stage file layout, and the 44 test-only cases off the GUI list

**Status:** closed 2026-11-12 (Claude, under the author's authority of 2026-11-11 ("fix all the issues"; "make decisions logically like i do")).

1. **Test-only cases.** The 43 that ISSUE-029 names (its 44 less the three `UT_*` that were already tests only, plus RP1218_BPM_VS_NASA_CODE and CR172490_PANEL_D_SHAPE_VS_DESIGN whose code still ships) are in `TEST_ONLY_CASES`: still registered, so their tests run them, but off the GUI's case list, the case records, the summary file and the figures. `CR172428_P68_BLOCKING_VS_PRINTED` is not on that list (ISSUE-029 keeps it as a unit check that the GUI's self-test and the smoke scripts drive). The case list has 57 entries (was 100), `NO_VERDICT_CASES.md` shrank to the shown cases.
2. **File names.** The per-stage split would cut 13 of 26 files apart function by function and change no behaviour, so it was not done. The original complaint (ISSUE-028: "to find CR172428_LEVELS_VS_MEAS one has to know it was Phase 44") is answered by naming each case file by its subject, in place in `src/` (`phase150b_file_names.md` lists old and new names). No line inside a function changed.

Was: open, not assigned to a phase. Recorded 2026-11-11 while closing Phase 150, by Claude under the author's authority of 2026-11-11. Organisation; no verdict, criterion or result is involved.

**What is left.**
1. Phase 150b: case runners in `src/cases/<stage>.jl` and testsets in `test/cases/<stage>.jl`, one move commit, no edit inside a function, testset counts and R11 baselines equal before and after. The mapping is in `history/reports/phase150_layout_and_cases.md`; 13 of 26 files span more than one stage, so files are split function by function.
2. The 44 cases ISSUE-029 marks "test": off the GUI list, the records and the CSV, with their tests kept. The registry rule "every registered case is listed" becomes "listed or test-only", and the unit tests that use these cases as stand-ins (CR3813_TABLED1_TRANSCRIPTION, CR3813_CABIN_GEOMETRY_VS_HAND, MANUAL_FIG3_GRID_CHECK and others) are moved to other ids.

**Why not in Phase 150.** Each needs its own full run of the affected testsets (about two hours here) and changes nothing a reader of the chart sees; the retirements, which do, were done first.

## ISSUE-039: CR172428_MERLIN_STRUCT_MODES_VS_PAIN: twenty generalized masses differ from NASA's in the in-plane part

**Status:** closed 2026-11-12 (Claude, under the author's authority of 2026-11-11 ("fix all the issues"; "make decisions logically like i do")). CR172428_MERLIN_STRUCT_MODES_VS_PAIN stays met (200/221); nothing changed in the code.

**Answers.**
1. **The in-plane terms are already tested.** `CR3813_APPD_SOLVER_VS_TABLED1` runs the same generalized-mass code (`mrp_appd.jl`) on NASA's own MRP deck and reproduces Table D-1: 32/32 frequencies, generalized masses median 0.11 %. A missing or wrong term would show there. So no term-by-term check is needed to rule out an error in the terms; none was found.
2. **About half are near pairs** (one diagnostic run, 2026-11-12; script not kept). The twenty sit closer to a printed neighbour of the same symmetry and axial order than the modes that pass do: median 4.0 % apart in frequency, against 8.7 % for the passing modes above 400 Hz. Where two such modes share their mass, the pair's total is what a solver fixes, and the split depends on the last digits of the matrices. For 9 of the 20 the pair's summed mass agrees with NASA's within 8 % (for example modes 164 + 165: −0.9 %, alone +18 % and −11.5 %; modes 101 + 110: −1.6 %). For the other 11 (for example 208, 225, 187/194, 212/223) the pair sum differs by 16–75 %, and the cause is not explained by the documents.
3. Peterson and Boyd (1978) is not in the repository. It would be a check against another method, which is verification and could not change the verdict.

**Recorded as** NASA's printout, not explained by the documents, for 11 of the 21 modes outside the rule. The case is met, and its rule allows 10 % of the modes to miss.

Was: open, not assigned to a phase. Recorded 2026-11-11 while closing Phase 142. Investigation. CR172428_MERLIN_STRUCT_MODES_VS_PAIN is met (200/221) and its criterion does not change.

**Decided as a ticket** by Claude under the author's authority of 2026-11-10 and 2026-11-11, following the author's choice for CR172428_APPB_WALL_ETA_VS_PAIN after Phase 139 (ISSUE-032): the phase's test found no cause, and the search goes on outside it.

**What is known** (`history/reports/phase142_flight_modes.md`).
- 21 of 221 modes are outside the rule: one in frequency (mode 29, −5.2 %), twenty in generalized mass (10–113 %).
- For the twenty, the shell and plate normal-displacement parts match NASA's printed SHELL W and PLATE W. The difference is in total − shell − plate, the in-plane part.
- The in-plane part is too large in ten modes and too small in ten. One missing term would give one sign.
- 17 of the twenty are symmetric and 17 lie above 680 Hz.
- The pairing rule is not the cause (two near-degenerate modes; swapping makes both worse).
- Mode 41, the earlier example of this difference, was a misread of the page (1802.69 kg printed; this code 1800.91).

**Questions.**
1. Which in-plane terms do Eqs. (D.17)–(D.29) of CR-3813 App. D put into the generalized mass of the floor and of the shell, and does `mrp_appd.jl` have each one? A unit test per term found.
2. Do the twenty have a neighbour of the same symmetry and M within a few per cent in frequency, so that the two solvers mix the same pair differently? Then the difference is a property of near-degenerate pairs, not an error.
3. Peterson and Boyd, J. Sound Vib. 60(1), 45–62 (1978) (D-30, not in the repository): the shell-with-floor theory CR-165869 p. 73 names. A check of the in-plane terms against it is verification, no verdict.

**Rules.** CR3813_APPD_SOLVER_VS_TABLED1 (32/32) and CR172428_MERLIN_STRUCT_MODES_VS_PAIN must stay met after any change to `src/`; a change rests on a printed equation, not on these twenty numbers.

## ISSUE-038: The uncertainty budget's nominal sample is not the pipeline's result

**Status:** closed 2026-11-12 (Claude, under the author's authority of 2026-11-11, "fix all the issues"): the cause was confirmed by the fix. `appd_cut_frequency` is the one cut-off rule for the pipeline and for `build_testarticle_cache`; the testset passes 55/55 (was 52/55). No case uses the budget (UNC_COVER retired in Phase 150e); its report carries a dated note. Was: open, not assigned to a phase. Recorded 2026-11-11 while closing Phase 140. No criterion, tolerance or data file is involved; no case with a verdict uses the budget.

**Decided as a ticket** by Claude under the author's authority of 2026-11-10 ("make the same logical choices ive made"), following the author's "Open a ticket" for the failing completeness check (ISSUE-036): the failure is outside the phase being closed.

**What is wrong.** The testset "Uncertainty budget (phase 31, V-UNIT)" (`test/runtests.jl`) fails 3 of 57 checks: the budget's nominal sample with η_T = 0.5 should equal `run_pain_pipeline(source = :e11, cabin_blocks = :parametric)` within 1e-6 dB and gives 86.977 / 83.065 / 75.426 dB against 86.996 / 83.093 / 75.627 dB at H1–H3.

**Cause (found, not fixed).** Not Phase 140: the cabin modes of the two paths are equal to the last digit (checked 2026-11-11). Since Phase 123 (2026-11-03) the pipeline keeps the App. D structural modes up to twice the highest tone (here 1200 Hz), while `build_testarticle_cache` (`src/uncertainty.jl`) still asks for the 32 lowest (`n_keep = 32`, no cut-off). The difference grows with the harmonic, as a missing set of higher modes would. The cause is read from the code; it has not been confirmed by a run with the cut-off added.

**Action.** Give the two uncertainty caches the pipeline's cut-off rule (one shared helper), re-run the testset, and state in the budget's report that its band was computed on 32 modes before that date. `UNC_COVER` carries no verdict (Phase 118a), so no verdict can move; its recorded numbers are re-run and dated.

## ISSUE-037: The Phase III trim has guessed inputs; cases that use it may carry a verdict they should not

**Status:** closed 2026-11-12 (Claude, under the author's authority of 2026-11-11 ("fix all the issues"; "make decisions logically like i do")).

**Result (one diagnostic run, 2026-11-12; script not kept, rule of 2026-11-10).** `CR3813_FIGE14_CABIN_LOSS_VS_PAIN` compares the band-average loss factor built from the trim's sidewall and end-plate conductances. Each guessed input was changed alone and the loss factor compared with the shipped one:

| Guessed input | Changed to | Largest change of the loss factor | Count within ±25 % |
|---|---|---|---|
| as shipped | | | 7/18 |
| side the facing sits on | skin side | 8.5 % | 5/18 |
| end-plate backing | the wall mass, not rigid | 43 % | 7/18 |
| both | | 44 % | 5/18 |
| G-10 wavespeed | 2000 m/s | 0 | 7/18 |
| mechanical connections | 18 screws, 4 lines | 0 | 7/18 |

The facing/septum loss factor is not guessed here: it is the 0.5 of the curve the case compares with (CR-3813 p. E-24). Two inputs that are not printed move the compared quantity by a third of the tolerance and by more than the tolerance. So by the input rule (Phase 118a; author: "if all inputs arent available then it should not have a verdict") **`CR3813_FIGE14_CABIN_LOSS_VS_PAIN` carries no verdict since 2026-11-12**; its recorded outcome (7/18) is kept. No variant passes, so nothing was chosen to pass. `CR3813_FIGE15_WALL_LOSS_VS_MEAS` has no criterion and no verdict; `GEXT_BOUND` and `H3_ATTRIB` were retired in Phase 150e. The chart has 19 cases with a verdict: 13 met, 6 not met.

Was: open, not assigned to a phase. Recorded 2026-11-10 during Phase 137a′. Record only: no case, flag or number has been changed.

**Author (2026-11-10).** Found while checking TP-2444's lining; the author asked for a ticket instead of following it inside Phase 137 ("write as issue ticket").

**What is wrong.** `phase3_trim` (`PAIN.jl/src/trim_loss.jl`) builds the CR-3813 Phase III trim. METHODOLOGY §10 ("What this recreation does not claim", register f) lists four of its inputs as V-ASSUMED: the facing/septum loss factor, the G-10 wavespeed, the mechanical connections (nine screws as a uniform lattice, the floor mounting as two lines, soft mounts treated as rigid; see `phase137b_e22_bridges.md`) and the end-plate backing. The input rule of Phase 118a takes the verdict from a case whose compared quantity rests on an input that is not printed or measured. Phase 137a′ applied it to `TP2444_PROP_NR_VS_MEAS`; it has not been applied to the other users of this trim.

**Who uses it.** Cases that call `phase3_trim` (directly or through `noise_reduction_test_article_inputs`) and can still carry a verdict, according to `no_verdict_by_rule` on 2026-11-10:

| Case | On the chart? | To check |
|---|---|---|
| `CR3813_FIGE14_CABIN_LOSS_VS_PAIN` | yes (not met 7/18) | whether the loss factor it compares uses the facing/septum loss factor or the mechanical path (`_run_e14_loss`, η_lining = 0.5 from CR-3813 p. E-24) |
| `CR3813_FIGE15_WALL_LOSS_VS_MEAS` | to check | same, for the structural loss factor (`_run_e15_struct_loss`, η_lining = 1.0) |
| `GEXT_BOUND` | to check | whether the trim enters its compared quantity at all |
| `H3_ATTRIB` | to check | same |

Cases already without a verdict that use it (`E18_TONES`, `T1`, `T1_FROM_E12`, `T2`, `CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS` and others) are not affected. The CR-172428 cases (`r172428_inputs`) use NASA's App. D deck trim (PF-105 deck table, 50.8 mm, 1.456 kg/m², η_T from the deck, no mechanical path), whose values are printed, and are not affected either.

**Action.** For each case in the table: list which of the four guessed inputs enter its compared quantity (by reading the code path, or by one diagnostic run that changes the input and shows whether the result moves; a diagnostic is not a case and gets no test). A case whose compared quantity moves with a guessed input loses its verdict by the 118a rule, with its recorded outcome kept; a case whose quantity does not depend on them keeps its verdict and says so in its text. Author's decision, dated, before any flag changes.

## ISSUE-036: Twelve source functions have no unit test, so the completeness check fails

**Status:** closed 2026-11-12 (Claude, under the author's authority of 2026-11-11): `test/unit/test_issue036_gaps.jl` tests the twelve (hand values, limits, error paths; 25 checks); `open_mode_window` (Phase 151) is exempt by name with its reason, since it starts a GUI process and its command is tested. The completeness check passes. Was: open, not assigned to a phase. Recorded 2026-11-10 during Phase 137a. Tests only: no criterion, tolerance, data file or recorded result is involved.

**Author (2026-11-10).** Asked whether to fix it inside Phase 137 or ticket it: "Open a ticket".

**What is wrong.** `test/unit/test_zz_completeness.jl` ("every src function has a unit test") fails: 12 functions are not named in any unit test. It fails the same way on `cf49c38` with the Phase 137a changes stashed, so the cause is earlier work, not Phase 137a. Where git shows when they came in: `plot_coverage_chart`, `_parse_chain_span`, `_parse_reference` with Phase 134 (2026-11-05); `_e12_mean_curve`, `_r996_unscaled_line`, `_shade_trim_range!` with the overnight Phases 136–147 (`787b414`, 2026-11-10). The others were added the same way, as one-line definitions:

| File | Functions |
|---|---|
| `cyl2d.jl` | `_cyl2d_default_NY`, `cyl2d_printed_NK` |
| `gui_inputs.jl` | `gui_default_project_path` |
| `validation_case_extras.jl` | `_e12_mean_curve`, `_r996_unscaled_line` |
| `validation_causes.jl` | `_nasa_gate_cell` |
| `validation_coverage.jl` | `coverage_figure_dir`, `plot_coverage_chart` |
| `validation_map.jl` | `_parse_chain_span`, `_parse_reference`, `reference_label` |
| `validation_plots.jl` | `_shade_trim_range!` |

**Action.** For each one, a unit test that would fail if it were wrong (a hand value, a limit or an error path), or, where a test would only repeat another (CLAUDE.md, "Add a test ... only if it helps"), a dated entry in the check's exemption list with the reason. Then the check passes again.

## ISSUE-035: The summary file and §0 date from 2026-11-02 and do not show the changes since

**Status:** closed 2026-11-11: `write_case_error_summary.jl` was run during Phase 142, so `case_error_summary.csv`, §0, NO_VERDICT_CASES.md and the coverage figures show the state of that day (147 cases). Recorded 2026-11-10 during Phase 136. Record only: re-running changes no criterion, tolerance or reference file.

**Author (2026-11-10).** Asked whether to regenerate it inside Phase 136: "whichever option does not take time away and just bring this up as a new issue ticket".

**What is wrong.** `validation_reports/case_error_summary.csv` was last written on 2026-11-02 (`PAIN.jl/scripts/run/write_case_error_summary.jl`); §0 of VALIDATION_GUIDELINE.md and NO_VERDICT_CASES.md are written from the same run. Since then:
- Phases 135f and 136a moved cases off the chart by rule (for example CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN, CR172428_DB_PRINTED_FORM_VS_PAIN, CR172428_DBA_PRINTED_FORM_VS_PAIN, CR172428_APPB_CABIN_ETA_VS_PAIN). The file still records them as not met; the chart and the why-not-met table already read the rule from the code, so they show no verdict.
- Phase 140 adopted NASA's printed grid rule; CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN's 57/168 in the file is from the old rule.
- Phase 136e found no other complete PAIN run in CR-172428; §0 does not say so yet.
- §0 still gives 18 independent comparisons; the chart gives 20 (Phase 135, family fix).
- **Regenerated 2026-11-11** (during Phase 142): `case_error_summary.csv`, §0, NO_VERDICT_CASES.md and the coverage figures, by `write_case_error_summary.jl`.
- Phase 137a (2026-11-10) retired `NR_PROP_TP2444_BR`, `NR_PROP_TP2444_PF` and `E22_BR`; the file, §0 and NO_VERDICT_CASES.md still list them until the writer is run.

**Action.** One full run of the writer, in the background. Each number that moves is recorded with its date, its before and after, and "post-hoc" where the earlier result was known. A case moved off the chart by rule keeps its earlier outcome as its recorded outcome, under "no verdict".

**Not done yet.** Nothing has been run.

---

## ISSUE-034: The shipped program form has no held-out test of all its parts; CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN changes only the trim damping

**Status:** closed 2026-11-12 as answered (Claude, under the author's authority of 2026-11-11 ("fix all the issues"; "make decisions logically like i do")): the three questions have answers from the record, and what is left is a stated limit, not an open task.

**Answers.**
1. `CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN` cannot carry a verdict. No pass criterion was fixed before its first run (its record: "what is compared fixed 2026-10-30", and "A pass means: No verdict"), and it was re-run four times after changes, one of which (run 10's floor-term sign, Phase 108) was read from run 10's own printed pairs. A criterion written now would be post-hoc. It stays shown as information: the shipped form on a second printout, within 2.0 dB at H2–H4.
2. No other printout exists in the documents: CR-172428 prints one complete scale-model run, the η_T = 2.0 table and flight run 10 (Phase 136e); CR-3813's runs predate NASA's correction; the User Manual prints no sample output.
3. The q = 0 and band-centre re-runs of CR-3813's runs were on the pre-correction program, so they say nothing about the shipped form (they were retired in Phase 150e; reports kept).

**What stands.** The shipped form's q = 0 choice has no held-out test. METHODOLOGY says so (limits register, 2026-11-12). A held-out test needs a PAIN printout that is not in the documents; if one is found, it is a new case with its criterion fixed first.

Was: open, not assigned to a phase. Recorded 2026-11-10 during Phase 136b. Investigation. No criterion, tolerance or verdict changes; CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN keeps its verdict.

**Author (2026-11-10).** "the test carries a verdict but an issue ticket needs to be created to encompass the full form independently".

**What is wrong.** The form the code ships with for CR-172428's tones (q = 0 cabin modes uncoupled, η_n per cabin mode, the band-centre rule; Phases 89–96) was read from NASA's App. B printout, and its run on those nine points (`CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN`, 9/9 within 1.2 dB) is post-hoc. Its held-out tests are:
- `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` (Table 12, p. 85; met 9/9, max 1.7 dB): the same scale-model inputs with only the trim loss factor changed to η_T = 2.0.
- `CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN` (p. 85; met 3/3): the band-centre η_n rule at three modes.

Both change only the damping. Nothing held out tests the q = 0 choice or the form as a whole on other inputs.

**Already on record.**
- Phase 136e: CR-172428 prints no other complete PAIN run for the scale model.
- `CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN` (Phase 102): the shipped form against PAIN's printed flight run 10, H2–H4, 6/6 within its tolerance (max 2.0 dB). It is the only other printout run on the shipped form, and it carries no verdict while CR172428_MERLIN_STRUCT_MODES_VS_PAIN is not met (Phase 142).
- The q = 0 and band-centre re-runs of CR-3813's printed runs (`Q0_REPRO_18b`, `Q0_E18`, `Q0_E21`, `BAND_REPRO_18b`, `BAND_E18`; Phases 88, 99) are on the pre-correction program, not the shipped one; they missed (for example 2/3, 1/3, 3/16).

**Questions to answer.**
1. Phase 142 settled CR172428_MERLIN_STRUCT_MODES_VS_PAIN on 2026-11-11 (met, 200/221). Can `CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN` now carry a verdict as the held-out test of the full form? Its criterion and date need checking against the rule (fixed before its first run, or post-hoc).
2. Is there another PAIN printout outside CR-172428 (CR-3813, the User Manual, the reports they cite) run with the corrected program, inputs and interior levels both printed?
3. What do the CR-3813 re-runs above say about the q = 0 choice, given that they run the pre-correction program?

**Not done yet.** Nothing has been run.

---

## ISSUE-033: CYL2D at 62.6°: this code rejects NASA's grid where NASA's program solved it

**Status:** closed 2026-11-12 (Claude, under the author's authority of 2026-11-11; report `history/reports/issue033_cyl2d_small_diameter.md`). The diagnostic of question 3 was run: on NASA's 10-interval grid, with the real parts taken, ε(0,0) is NASA's 0.96858, all 53 mode types are NASA's, and every frequency is 0.30–0.31 % low. So the check was what kept the code off NASA's grid. Since NASA's program has no such rejection (User Manual §5.1, EIGRF) and printed modes for this grid, the code now uses the real parts on NASA's printed grid; the 0.001 threshold is unchanged and still applies to every other grid. `CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN` stays not met (0.30 % against 0.1 %); the common factor is not explained by the documents, and no input was chosen from it. Was: open, not assigned to a phase. Recorded 2026-11-10. Investigation. No criterion, tolerance, threshold or verdict changes.

**Author (2026-11-10).** On CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN's cause: "i guess it would be both create a new issue ticket for this case since our code isnt relating to nasas in this aspect". The cause record (Phase 135d) is "approximation in this recreation", with the unexplained part stated in its sentence.

**What is wrong.** On NASA's printed grid rule (CR-165869 pp. 60–61, adopted in Phase 140) CYL2D reproduces PAIN's printed cabin modes for the narrow body (73.7°, 61/61 within 0.1 %) and the Merlin IVC (50°, 51/51). For the small-diameter aircraft (62.6°, a = 1.145 m, NASA's grid of 10 intervals) it does not run on NASA's grid at all:
- App. C's one-sided curved-wall rows (Eq. C.2) make the matrix non-symmetric, so some eigenvalues come in complex pairs (Phase 79b diagnosis).
- This recreation added a check in Phase 79b (2026-10-28): the kept modes must be real within |Im|/|Re| ≤ 0.001, or the grid is rejected (`src/cyl2d.jl`, `_solve_parity`). At 62.6° the worst kept mode is 0.0012.
- The code then falls back to the next grid that solves, 12 intervals (Q60, 2026-10-29). On it: 0/53 frequencies within 0.1 %, mode types 37/53 (`history/reports/phase140_cyl2d_printed_rule.md`).
- NASA's program printed modes for this grid (CR-172428 App. C, deck p. 210), so it solved it. The documents do not say how it treated complex eigenvalues.

**Why it matters beyond the case.** The GUI's automatic floor angle picks 62.6° for a 2.5–2.7 m fuselage (Phase 120), so every prediction in that size class runs on the fallback grid, not NASA's.

**Already on record.** Phase 105: no App. C grid tried reproduced the small-diameter list (best about 2 %). So accepting NASA's grid may not be enough on its own.

**Questions to answer.**
1. Does CR-3813 App. C or the User Manual §5.1 say how complex or nearly-real eigenvalues are handled (real part, a symmetrised matrix, another solver)? **User Manual §5.1 re-read 2026-11-11 (Phase 140 closing):** it names the IMSL routine EIGRF (eigenvalues of a real general matrix, so complex pairs are returned as such) and VSRTR / VSRTU (sorting), and says nothing on complex values. CR-3813 App. C is still to be re-read for this.
2. Is this code's curved-wall row at 62.6° the same as App. C's, node by node? The asymmetry comes from those rows.
3. A one-question diagnostic (a script and a report, no case, no verdict, post-hoc since the list was seen): on NASA's 10-interval grid at 62.6°, take the real parts despite the check and set them against NASA's list. If they match, the check is the whole cause; if not, something else in the scheme differs.

**Rules.** The 0.001 threshold is not changed because of this result: a threshold chosen after seeing it would make the case pass by construction. A change needs a basis in the documents (question 1) and is dated before CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN is re-run.

**Not done yet.** Nothing has been run.

---

## ISSUE-032: CR172428_APPB_WALL_ETA_VS_PAIN and CR3813_FIGE14_CABIN_LOSS_VS_PAIN: the loss factors disagree with NASA's by up to a factor of two; look for an error in the method

**Status:** closed 2026-11-12 (Claude, under the author's authority of 2026-11-11 ("fix all the issues"; "make decisions logically like i do"); report `history/reports/issue032_structural_loss_card.md`).

**Cause found and fixed.** A per-band structural loss factor from cards 12–14 is η_r^struc of CR-3813 Eq. (79): "either a measured value or an estimate" (p. 42), with Eq. (80) the estimate when none is given; the external radiation loss of Eq. (81) is added to it. The User Manual (§5.4.3) prints the input structural and the external radiation loss factors as separate items. This code let the card replace the radiation loss too, so shell modes, whose η_r is mostly radiation above 470 Hz, came out at 0.51–0.80 of NASA's. Eqs. (82), (A.8), (A.10), (A.11) and the ETASTR change (CR-172428 p. 178) were checked against the pages first and match.

**Results (post-hoc).** CR172428_APPB_WALL_ETA_VS_PAIN 32/32 within ±25 %, all within 6 % (was 17/32). It carries no verdict now: the place of the error was found by comparing with App. B, the case's own data (independence rule, ISSUE-021); the first run, not met 17/32, stays on record. The shipped tones against NASA's printout: 8 of 9 closer, 5000 rpm H3 −1.88 dB (was −0.76). CR172428_LEVELS_VS_MEAS stays not met 5/9; CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN stays met 9/9 (largest 1.7 → 1.3 dB, closer to NASA). The chart now has 18 cases with a verdict: 13 met, 5 not met.

**CR3813_FIGE14_CABIN_LOSS_VS_PAIN** carries no verdict since ISSUE-037 (inputs not printed). This fix does not touch its acoustic loss factor.

**Held-out test:** ISSUE-041.

Was: open, not assigned to a phase. Recorded 2026-11-10. Investigation. No criterion, tolerance or verdict changes. Follows ISSUE-023, whose phase (139) ended with no cause found.

**Author (2026-11-10).** "there must be something wrong with this function methodlogical wise this needs further investigation".

**How large the misses are** (`history/reports/phase139b_band_centre.md`, Phase 139a):

| Case | Where it agrees | Where it misses |
|---|---|---|
| CR172428_APPB_WALL_ETA_VS_PAIN (structural loss factor of Eq. (82), ±25 %, 17/32) | Every mode up to 470 Hz (modes 1–11, any shell share): within 12 %; above 470 Hz, the modes with almost no shell motion (shell-bending share under 0.05; modes 18, 23, 24, 26): within 6 % | Every other mode above 470 Hz: 0.51–0.80 times NASA's value. Shell modes 6, 8 and 9 (share 0.54–0.77) are 0.88–0.94 below 470 Hz, so the miss follows frequency as well as shell share |
| CR3813_FIGE14_CABIN_LOSS_VS_PAIN (band-average acoustic loss of Eq. (78), ±25 %, 7/18) | 400–500 Hz | 1.1–1.7 times NASA at 630–1250 Hz (2.29 at 200 Hz); 0.47–0.68 times above 1600 Hz |

The two patterns are not the same, so one cause for both is not shown.

**Ruled out so far.** Modal masses (within 1 %), the trim admittance (App. B p. 197, within 2 % to 1 kHz), truncated mode shapes, an included Σ η_r″ and the other forms of Eq. (A.8) (VALIDATION_GUIDELINE §2.27); NASA's per-band PF-105 table in place of Fig. A-2 (Phase 118, §2.29); evaluating ω and the trim at the band centre (Phase 139b: 15/32, not supported).

**What points at the method.** The same trim model gives NASA's cabin-mode loss η_n (`CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN` 46/46 within 10 %). So the trim admittance is right where it enters Eq. (77) and low where it enters Eq. (82), above 470 Hz, wherever the mode has shell motion.

**Leads not yet tested.**
1. Eq. (82) and Eq. (78) as coded, term by term, against the report the trim model comes from: CR-165869 §3.1 Eq. (28) (PDF pp. 43–44, the loss factor from the wall conductance) and §3.7 (PDF p. 83). A transcription, area or unit error in the shell term, or a frequency dependence of the trim term that is wrong above about 470 Hz, would each give part of what the curves show; the pattern has both parts.
2. The shell term's integral: over which area it runs (trimmed sidewall only, or the whole shell) and with which mode-shape normalisation, against CR-172428 App. A.
3. A second NASA data set before any change: CR-172428 App. C prints a LOSS FACTOR column for the Merlin IVC structural modes (PDF p. 223 on). If the same shell-share pattern shows there, the cause is in this code's equation, not in one input set.
4. CR3813_FIGE14_CABIN_LOSS_VS_PAIN: which modes enter each band of Eq. (78)'s average, and how they are counted, against CR-3813's definition.

**Rules.** A finding comes from the documents, not from the effect of a change on the two cases. If a code change follows, both cases are re-run with unchanged criteria and labelled post-hoc; the held-out check is lead 3, with its criterion dated before it is compared.

**Not done yet.** Nothing has been run.

---

## ISSUE-031: Not-met cases where a published prediction misses the same way: CR172428_LEVELS_VS_MEAS, TP1964_NR_CHANGEOVER_VS_MEAS and PEREIRA_FIG8_DIRECTIVITY_VS_MEAS should look different on the coverage chart

**Status:** closed 2026-11-12 (Claude, under the author's authority of 2026-11-11 ("fix all the issues"; "make decisions logically like i do")). Verdicts unchanged: a case that misses its gate stays not met.

**Rule (written 2026-11-12, before Pereira's CFD was put on the gate).** A not-met case is marked when a published prediction of the same quantity at the same points, put on the case's own tolerance and rule, also misses, and that prediction is either PAIN's own printed output or a method of higher fidelity (`published_prediction_on_gate`, `method_limit` in `validation_causes.jl`).

**The two questions, decided as the author's words of 2026-11-10 lead.**
1. TP1964_NR_CHANGEOVER_VS_MEAS: **no mark.** Its NASA curve is CR-159363's earlier model with three choices not printed, this code does not reproduce it, and it scores better (12/18) than this code (9/18). The author's "limitation of the code itself" holds only where the code reproduces the prediction. The table still shows the curve's count, with "no mark".
2. PEREIRA_FIG8_DIRECTIVITY_VS_MEAS: **marked.** Pereira's CFD, computed from the digitized Fig. 8 on the same gate: H1 7/7 within ±1.7 dB, H2 5/7 within ±3 dB (−3.9 dB at −20°, −3.1 dB at −10°), so 12/14: it misses too. The −3.1 dB point is within the digitization's ±0.3 dB of the gate (data file header); the −3.9 dB point is clear of it, so the mark does not rest on reading error alone (code review, 2026-11-12). This code: 10/14. The author: "if we are getting the same results as CFD which is higher fidelity thats just a limitation of the code".

**On the chart.** A marked bar is drawn half as strong with a black outline, and its text reads "prediction misses too". The status page counts these apart (2 of the 6 not-met cases: CR172428_LEVELS_VS_MEAS, PEREIRA_FIG8_DIRECTIVITY_VS_MEAS). The "why not met" table names the prediction it used.

Was: open, not assigned to a phase. Recorded 2026-11-10. Labels. No verdict changes: a case that misses its gate stays not met.

**Author (2026-11-10).** On CR172428_LEVELS_VS_MEAS and TP1964_NR_CHANGEOVER_VS_MEAS: "This really explains the limitation of the code itself and should be labeled differently on the coverage map". On PEREIRA_FIG8_DIRECTIVITY_VS_MEAS: "if we are getting the same results as CFD which is higher fidelity thats just a limitation of the code".

**Today.** Since Phase 137c a not-met bar whose gate NASA's printout also misses has " · method limit" added to its text (`method_limit` in `src/validation_causes.jl`; the bar text in `src/validation_coverage.jl`). It is drawn like any other not-met bar.

| Case | This code against the measurement | This code against the published prediction | The published prediction against the measurement | What it shows |
|---|---|---|---|---|
| CR172428_LEVELS_VS_MEAS | 5/9 within ±4 dB, worst 18.0 dB | Shipped form against NASA's printout: `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` 9/9, largest 1.19 dB (post-hoc, no verdict); held-out `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` met 9/9, largest 1.73 dB | NASA's printout 5/9 on the same gate; 14–18 dB under the measured H1 at 3000 and 5000 rpm | The code works like PAIN and PAIN misses the measurement. A clean method limit |
| TP1964_NR_CHANGEOVER_VS_MEAS | 9/18 within ±5 dB, worst 17.0 dB | `TP1964_NR_CHANGEOVER_VS_NASA_PRED` 8/18, worst 10.0 dB, no verdict: NASA's curve is CR-159363's Phase I prediction with three choices not printed as numbers (mode (1,1) left out, coupled modes moved apart, radiation damping raised; `phase138_ref2_inputs.md`) | NASA's curve 12/18 | Not clean. The NASA curve is an earlier model with hand-made choices, not PAIN as shipped; it does better than this code (12 against 9), and this code does not reproduce it |
| PEREIRA_FIG8_DIRECTIVITY_VS_MEAS | 10/14, worst 3.7 dB | No NASA program. This code's H1 directivity is within 0.8 dB of Pereira's own blade-element prediction (Phase 72) | Pereira's CFD ("Numerical" in Fig. 8, digitized in `data/pereira/pereira_fig8_directivity.csv`) misses at the same angles by similar amounts (H2: 3.9, 3.1, 1.2, 0.2, 2.6, 1.9, 2.4 dB, VALIDATION_GUIDELINE §2.14) | A limit shared with a method of higher fidelity; the record also names the set-up (the open-jet nozzle 0.04 m behind the −20° microphone) |

**Is PEREIRA_FIG8_DIRECTIVITY_VS_MEAS circular?** No, but it tests less than its title says. Its loads are scaled to Pereira's measured thrust and torque (Table 3; s_T 0.99–1.08), and it is compared with a different measurement, the sound at the microphones. So it tests the acoustic step given the measured loads, not the blade-element loads or the polars. The scaling is small: unscaled, thrust is +0.7 % and torque +3.5 % from Table 3 (Phase 69); 0.7 % of thrust is about 0.06 dB of level. The label "loads scaled to measured thrust and torque" is Phase 141a; the unscaled second line is the open Pereira part of 141c.

**Proposed action.**
1. A separate state on the chart for "not met: the published prediction misses the same way", drawn apart from not-met bars that this code alone misses (own colour or hatch, own count in the totals). The verdict text stays "not met".
2. Beside such a bar, the code-against-prediction result, so the reader sees whether the code reproduces the prediction.
3. The mark's rule widened from "NASA's printout" to "a published prediction of the same quantity at the same points", which brings in Pereira's CFD. The rule is written and dated before it is applied to any case.

**Open questions for the author.**
- TP1964_NR_CHANGEOVER_VS_MEAS: keep the mark, or a weaker label ("NASA's earlier prediction also misses"), since the code does not reproduce that curve?
- PEREIRA_FIG8_DIRECTIVITY_VS_MEAS: the CFD misses are taken from the case text; the rule of step 3 needs them computed from the digitized file and set against the same ±1.7 dB and ±3 dB gates.

**Not done yet.** Nothing changed.

---

## ISSUE-065: A cabin input left out takes NASA's test-article value

**Status:** open 2026-12-26, found in the no-silent-fallbacks work (GitHub #8, `COMPLETED_PHASES.md` §8en); the
question is GitHub #22. Not assigned to a phase.

**What happens.** A project that leaves out a cabin input (radius, length, propeller distance, skin and structure, cabin
damping, air) takes NASA's test-article value; the run warns and lists it in `provenance.nasa_defaults`. It is not
silent, so #8 leaves it, but the effect can be large: the Commander 695A without `cabin.r_p_m` gives 153.5 / 161.4 dB
for H1 / H2 instead of 92.7 / 96.4 dB (the reviewer's runs, 2 harmonics). The ATR 72-500 without it put the propeller
inside its fuselage and gave 191.0 / 180.9 dB; such a geometry now gives a warning (#8). It is not an error, because
ten examples have it: the BBN Aero Commander tips (tip radius 1.18 m) and the eight Report 996 files (0.61 m) sit at
NASA's r_p = 0.965 m on its 0.508 m fuselage.

**Evidence.** 14 of the 16 example projects rely on at least one such default: the twelve propeller-only examples
(Hartzell, the BBN Aero Commander tips, Pereira, Report 996) on all 31, the ATR 72-500 and the Q400 on six (theta0_deg,
eta_n_bare, C_struc, NY, d_m, structural_solver). Only `aircraft_scale_hartzell_cabin_full.json` and
`commander695a_cr178004.json` rely on none.

**Options.** (1) Keep it: listed, with a warning. (2) An error for a real aircraft, with a project that means NASA's
test fuselage saying so in one key; the twelve propeller-only examples gain that key, the ATR and Q400 their six values.
(3) An error for every field, each example writing out every value.

---

## ISSUE-064: CR-172428 page numbers in two numberings

**Status:** closed 2026-12-22, found in the readiness pass (author: "how should i go through the html and do readiness
check"); record in `COMPLETED_PHASES.md` §8ec. Not assigned to a phase.

**What was wrong.** NASA CR-172428's PDF runs 10 pages ahead of its printed page numbers. A case's figure reference holds
a label (the report's page) and a PDF page (where the window and the website point). Six PDF pages were the printed
number, so they opened the wrong page: CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN (85, now 95),
CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN (86, now 96), CR172428_CABIN_FREQ_341MPS_VS_PAIN (185, now 195),
CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN (221, now 222), CR172428_MERLIN_STRUCT_MODES_VS_PAIN (213, now 223),
CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN (237, now 247). Elsewhere the label gave the PDF page as if printed: App. B
"p. 195" (printed 185), "p. 194" (184), "p. 197" (187 for the trim, 197 for the pairs), "p. 206" (196), "p. 207" (197),
"p. 212" (202), "pp. 196–212" (186–202), "pp. 198–210" (188–200).

**Evidence.** Every page was opened in the PDF and its printed number read (for example PDF 89 prints 79, Table 10;
PDF 96 prints 86, Table 12; PDF 223 prints 213, the business aircraft's structural modes); a second session checked 16
pages the same way.

**Done.** Labels give the printed page, PDF pages the PDF page, in the figure references, the plot legends, the
docstrings and comments, and `CASE_RECORDS.md`. The App. C "p. 212" references were already printed and are unchanged.
No number, criterion or verdict changed. Plots drawn before this keep the old legend text until the case is run again.

## ISSUE-063: the Dash 8 Q400's first tone: what remains is not explained by the treatments the model lacks

**Status:** closed 2026-12-21 (author: "yes contiunue fixing the tool until there is nothing open"): diagnosed from the
example's study rows and five structural runs, cause not established, inputs not found (as ISSUE-061). No input changed.
Raised 2026-12-21 when the author asked "if thats not closed how does that mean the q400 is close". Not assigned to a
phase. The example carries no verdict.

**What was wrong.** The Aircraft comparisons page said that on the Q400 "what remains is of the size of the vibration
absorbers and synchrophasing the model does not include". The remainder (106.9 dB predicted against about 100.3 dB, the
NVS-off estimate) is measured against Bombardier's quoted NVS reductions added back, and the NVS works through active
tuned vibration absorbers on the frames (Couture et al. 2000, report `issue060_first_tone_2026-12-21.md` section 3), so
the absorbers were counted twice. The page also gave the Q400's first tone as "about 12 dB above" its estimate without
saying that was before the cabin damping (now about 7 dB), and compared the Q400 with an estimate and the ATR with a
measurement.

**Diagnosis.** Against the measurement as taken (80 Hz band, front seat, NVS on, about 89 dB) the first tone is about
18 dB high (17.9); the ATR's is about 23 dB high against its Class 1 tone. Against the estimate it is 6.6 dB high. The
study's assumed inputs move the first tone from 104.3 dB (3,000 hp, -2.6 dB) to 107.8 dB (hub level with the axis,
+0.9 dB); the lowest is still 4.0 dB above the estimate. Synchrophasing is reported at a few dB (1.5-3) on twins; the
band is read from a bar chart (about +/-1 dB) at one seat against PAIN's cabin average. Together these can make up the
6.6 dB, but that is a sum of unknowns, not a cause. The Q400's skin, stiffener spacing and trim are printed; its
stringer, frame and floor sections are another aircraft's (CR-172428 Table 13) and its structural damping is PAIN's
default, so those were run one at a time (report section 10): stringer stiffness x4 -0.1 dB, frame stiffness x4 +0.1 dB,
both x4 +0.1 dB, floor mass x2 -2.4 dB, structural loss constant C 3 -> 6 -0.7 dB. The lowest, 104.5 dB, is still
4.2 dB above the estimate. The blade was varied in ISSUE-060 section 1, before the damping change: four Report 1377
blades with XFOIL data raised the cabin first tone by 1.2-2.3 dB (112.5 to 113.7-114.8 dB). Not varied: the trim's foam
data.

**Done.** The Aircraft comparisons page compares both aircraft against what was measured, labels the Q400's NVS-off
figure an estimate that already includes the absorbers, dates the 12 dB as before the damping, and no longer puts the
remainder down to absorbers and synchrophasing on either aircraft; the Q400 summary has a first-tone tile and the same
wording; the Q400 example page, LIMITATIONS.md and ROADMAP.md say the same.

---

## ISSUE-062: the Q400 example's root station has a non-physical blade-element solution

**Status:** closed 2026-12-21 (author: "can you close these open items or diagnose"). Cause: the Prandtl hub loss. The
station is 0.005 R outside the hub, so F is 0.27-0.33 across the propeller branch, and with a local solidity of 0.61 the
momentum balance has no root there (a 20,001-point scan finds none; without the hub loss there is one, at 7.8 deg angle
of attack). CCBlade then returns its fallback root with no through-flow. The hub-loss model is kept (every validation
case uses it) and the Q400 example is unchanged (its cabin tones move by at most 0.2 dB); every aircraft run now flags a
station solved off the propeller branch or past the built-in polar's clamp, with its share of the thrust
(`blade_station_check`; report `issue060_first_tone_2026-12-21.md` section 8). The text below is the issue as raised.
Raised 2026-12-21 by the airfoil-data check the author asked for ("is this fine to have looks like we dont need viterna
post stall xfoil data or should we have that how much does it really change prop noise levels"). Not assigned to a phase.

**What is wrong.** In the Q400 example's cruise row (HP_1650 blade scaled, pitch 27.56 deg solved for 3,947 hp), CCBlade's
solution at the innermost station (r/R 0.191, hub 0.186) has an axial induction of -0.996 and an inflow angle of -0.17 deg:
no flow passes through the disc there. Its angle of attack is 94.8 deg, where the blade angle (94.6 deg) less the
geometric inflow angle (79.3 deg) would give about 15 deg. The built-in polar holds its lift at the cap, so the station
carries 9.2 % of the thrust. The hub-loss factor there is 1.0, but that follows from the inflow angle near 0.

**What it changes.** Little for the noise: with XFOIL tables and the Viterna extension the station's share is 1.4 %, the
thrust 6 % lower, and the cabin tones within 0.2 dB (report `issue060_first_tone_2026-12-21.md` section 7). The ATR
example has no such station.

**Possible causes (not run).** CCBlade's residual has more than one root at a station whose blade angle is near or past
90 deg, and its bracketing picks the one with no through-flow; the hub loss, whose hub lies 0.005 R inboard of the station and
which enters the solution through 1/sin φ; or the stand-in blade's root twist (67 deg) is not meant
for the Q400's advance ratio (J about 3.2).

**Done when.** The solver's root choice at that station is diagnosed, and either the solver is fixed, the blade is
trimmed, or a run warns when a station's induction is near -1.

---

## ISSUE-061: the ATR 72-500's first tone is about 23 dB above a Class 1 measurement of it

**Status:** closed 2026-12-21 (author: "can you close these open items or diagnose"): diagnosed, cause not established,
inputs not found (as ISSUE-048 and 049). Run one change at a time (report `issue060_first_tone_2026-12-21.md` section 9):
power 1,500 hp -2.9 dB, shell mass x2 -4.1 dB, frame stiffness x4 -2.7 dB, structural damping x2 -0.1 dB, the ATR's floor
angle +1.3 dB, cabin length halved -2.0 dB; the outside level would have to be 23 dB too high, while the source model is
a median 6 dB high in flight near the tips (ISSUE-048). No single input explains the gap; only a stack of assumptions
with the absorbers and synchrophasing the model lacks would. It needs the ATR's structure, its cruise power, or a
measurement with the absorbers off. The example is unchanged. The text below is the issue as raised.
Raised 2026-12-21 when the author asked how the ATR comparison separates the propeller from other sources ("so nothing is
differentiating it from other noise sources", "sounds like a major assumption") and a better measurement was found. Not
assigned to a phase. The example carries no verdict.

**What is wrong.** Müller et al., ICAS 2022, measured an in-service ATR 72 in cruise at 17,000 ft with a Class 1 B&K 2270
(row by row, 76.5-82.6 dB(A)) and a calibrated recording at seat 9D/F whose 1/12-octave spectrum resolves the propeller's
first tone: about 86 dB at 100 Hz (read from Fig. 14, about +/-3 dB), about 25 dB above the broadband around it. The ATR
example predicts 108.6 dB for that tone (cabin average, both propellers, with the cabin damping of ISSUE-060): about
23 dB high (22.6). The propeller tones alone (89.3 dB(A)) are also above that cabin's whole level.

**What it is not.** Other noise sources (the 1/12-octave tone stands well above them); the lining (2026-12-20 sweep); the
blade (ISSUE-060, section 1); the cabin damping alone (applied; it took 7.5 dB off). One seat against the cabin average
and the reading of the plot are worth a few dB, not 23. Vibration absorbers and synchrophasing are reported to remove
about 10-13 dB and a few dB.

**Possible causes (not run).** The power flown (not published; 2,132 hp maximum cruise rating assumed); the outside level
(this tool's source at ATR scale has no direct check against a measured ATR fuselage); the assumed structure (another
aircraft's cards); the coupling of the first tone to the cabin's lowest modes in a long cabin. A measured ATR fuselage
surface pressure, or the ATR's power in cruise, would separate the first two.

**Done when.** The causes are run as diagnostics and recorded, as for ISSUE-060.

---

## ISSUE-060: the first propeller tone of the ATR 72-500 and the Dash 8 Q400 is predicted about 12 dB high

**Status:** closed 2026-12-21. Diagnostics run (author: "run those diagnostics"; `reports/issue060_first_tone_2026-12-21.md`,
`COMPLETED_PHASES.md` §8ds), then applied 2026-12-21 (author: "apply those changes"): option (b) with a measured cabin (option c's search found a
regional-airliner cabin, not a turboprop's): both examples take the reverberation time DLR measured in a Dornier Do728
cabin (Misol 2019, Table 2), through cards 16-18, marked as an assumption from
another aircraft and chosen after the diagnostics (`COMPLETED_PHASES.md` §8dt). ATR baseline 96.9 to 89.3 dB(A), first
tone 116.1 to 108.6 dB; Q400 90.0 to 84.7 dB(A), first tone 112.5 to 106.9 dB, third tone 67.3 to 74.1 dB (the input
replaces the lining's damping, which absorbs more near 250 Hz). Raised
2026-12-21 at the author's request ("yes you should fix the q400 source links and first tone ticket"), from the aircraft
comparisons of 2026-12-20 (`reports/aircraft_comparisons_2026-12-20.md`, `COMPLETED_PHASES.md` §8dp). Not assigned to a
phase. Neither example carries a verdict, so no recorded verdict is affected.

**What is wrong.** On both turboprop airliners the cabin level of the first propeller tone (the blade passing
frequency) is well above the measurement, while the second tone is close and the higher tones are under:

| Aircraft | First tone, predicted (both propellers) | Measured | Over |
|---|---|---|---|
| ATR 72-500, 98.4 Hz | 116.1 dB; 96.9 dB(A) of tones | 77.7 / 77.8 dB(A) of all sources (Lee et al. 2023) | 19 dB(A) overall |
| Dash 8 Q400, 85 Hz | 112.5 dB | 89 dB in the 80 Hz band with the noise suppression on; about 100.3 dB with Bombardier's reduction added back (NIOSH) | about 12 dB |

**Evidence so far.**
- Not mainly the assumed lining: on the ATR, every realistic trim panel (0.5-2 kg/m2, the Q400's 0.765) gives 93.6-95.5
  dB(A); only an 8.1 kg/m2 panel, about ten times the Q400's, comes near the measurement (80.4). The Q400, run with its
  published trim, is over by about as much.
- In this model every realistic lining raises the first tone 6-10 dB above the bare wall (ATR sweep). With a lining the
  cabin's damping comes only from the lining's absorption (diagnostic of 2026-12-01: raising the cabin loss factor then
  changes nothing), which is small near 100 Hz for fibreglass.
- The Merlin IVC (CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN, met against NASA's PAIN) is also lined (0.055 m + 1.95
  kg/m2), and its first tone is within about 1 dB of the measured flight level, but there the pressure on the fuselage
  is NASA's printed ANOPP field, not this tool's source. On the ATR and the Q400 the tool computes that pressure from an
  assumed blade (HP_1650, scaled) and PAIN's built-in polar.
- The diagnostic of 2026-12-01 found the ATR's computed outside level close to the Commander 695A's measured one (a
  smaller propeller), which points the other way. The two have not been reconciled.

**Possible causes, each with a diagnostic (the author decides which to run; none adopts anything).**
1. **The propeller half: the assumed blade and polar.** Run the ATR and the Q400 with other stand-in blades of the
   same size and with XFOIL polars in place of the built-in polar, and record how the outside level at the first tone
   moves; compare the outside level with a published turboprop fuselage-surface measurement at similar size and tip Mach
   if one is found.
2. **The damping of a lined cabin.** Add the absorption of seats and passengers as a documented input from the
   literature (not fitted to these aircraft) and record the first tone with it; check whether the Merlin's lined cabin
   behaves differently and why.
3. **What the real aircraft have and the model does not.** Tuned vibration absorbers on the frames and propeller
   synchrophasing (and the Q400's noise suppression, already allowed for by NIOSH's quoted reductions). Record what the
   literature says they remove at the first tone; they cannot be run here.
4. **The measurement.** The ATR level is all sources at one seat from a phone app; the Q400's has the suppression on.
   No change to the model; a better measurement would be a new source.

**Found (2026-12-21).**
1. The propeller half: ruled out as the main cause. Four NACA Report 1377 blades, scaled, with XFOIL polars and the
   pitch re-solved for the same power, give an outside level 0.6-2.2 dB above the stand-in blade (cabin first tone
   +0.7 to +2.3 dB).
2. The damping of a lined cabin: the main cause found. The damping the model applies to the cabin modes near the first
   tone (the lining's alone) is 0.015 (ATR) and 0.019 (Q400); a reverberation time of 0.2-0.3 s implies 0.073-0.11,
   4-7 times more (assumed: Plaumann et al. 2025 measured 0.15-0.2 s in a foam-lined A320 test section and call 0.2 s
   close to, but slightly below, real A320 cabins; 0.3 s is an assumed upper value, not a published one). With it as a floor the first tone falls 7-11 dB (ATR 116.1
   to 105.3-107.5 dB, Q400 112.5 to 103.7-105.8 dB); with at least PAIN's bare default 0.05, 5-7 dB; occupied seats
   (alpha 0.4) added to the lining, 5-6 dB. With equal damping the lining adds only 2.4 dB over the bare wall. The
   Merlin's cabin is as lightly damped (0.016) but has 2 modes in its first tone's band (ATR 13, Q400 8), so its tone
   is off resonance: more damping changes it by under 1 dB, and it matches the measurement.
3. Absorbers and synchrophasing (literature, not run): reported reductions of about 10-13 dB (absorbers, at the tone they
   are tuned to) and a few dB of cabin average (synchrophasing on twins), the size of what remains on the ATR (8-11
   dB(A) with the reverberation-time damping).
4. The measurements: unchanged.

**Correction (2026-12-21, after closing).** The ATR measurement used here (Lee et al. 2023) is overall levels from a
phone app: it cannot separate the propeller from other sources, and its accuracy near 100 Hz is not known. The damping
conclusion rests on the diagnostics and on a pattern across three weak comparisons (that one, the Q400's estimate with its
suppression off, and the Do728 study), not on any one measurement. A Class 1 measurement of an ATR 72 found afterwards
(Müller et al., ICAS 2022) resolves the first tone and shows it still about 23 dB high after the change: for the ATR
"the rest is of the size of the absorbers and synchrophasing" does not hold. That is ISSUE-061.

**Options (the author decides).** (a) Record this and leave the examples as they are. (b) Give the examples a cabin
loss factor per band from a published reverberation time through PAIN's existing cards 16-18 (`eta_n_band`; they replace
the lining's damping, which near these tones is the smaller), marked as an assumption from another aircraft. (c) First find a measured reverberation time of a turboprop cabin near 100 Hz to
use instead of the A320 value. No code change is needed for (b) or (c).

**Done when.** Each cause run is recorded in a dated report with what it changes at the first tone, and the issue
states which causes are ruled in or out (done 2026-12-21); the author's option is carried out. Nothing is tuned to the measured levels; any input added (for example seat
absorption) comes from a source, not from these aircraft.

---

## ISSUE-059: three cases cite a report that was never written

**Status:** closed 2026-12-20 by option 1 (author: "sounds like option 1 can be fixed pretty easily by pointing to something useful so you can proceed with that"): `CODE_F1A_VS_GUTIN` points at `phase66_bemt_f1a.md`, which records it, and the two polar displays at their records in `CASE_RECORDS.md` (a display has no report); a unit test checks that every report a case names exists (`COMPLETED_PHASES.md` §8dn). Opened 2026-12-17, found by Claude while moving the reports to `docs/history/reports/` (ISSUE-058); not
caused by the move (none of the three files was in the repository before it). Not assigned to a phase.

**What is wrong.** A case result carries the path of the report that records it (`report_path`). Three runners in
`PAIN.jl/src/cases_core.jl` name a file that does not exist: `README.md` (line 604), `polar_display_r996.md` (line 2150)
and `polar_display_pereira.md` (line 2285). The window's "report" link for those cases points nowhere.

**Proposed action (the author decides).** 1. Point each at the report that does record it (the Phase 67 polar-display
report for the two polar cases), or 2. give no report for them. No number, criterion or verdict is involved.

---

## ISSUE-058: the repository is hard to find one's way in

**Status:** closed 2026-12-17: the four decisions below are done (`COMPLETED_PHASES.md` §8dl). Raised the same day by the author ("the directory looks very messy too as well as content within md files"), who then chose each action (Claude's questions, the author's answers).

**What is wrong.**
- `PAIN_Program/README.md` is 421 lines; its status table (about 200 lines) dates from October and contradicts the
  status page and the roadmap (old T1 levels, "post-hoc" labels, "phase 17 is next").
- `docs/` mixes what a reader needs now (methodology, validation, inputs) with the project's history (the plan, the
  completed phases, the issues, the validation history, 16 task specs of finished phases, 123 reports in one folder,
  70 of them named by phase number).
- `PAIN.jl/scripts/checks/` keeps 20 diagnostic runners whose questions are answered, against the rule that such a
  runner is removed and its report kept (CLAUDE.md). `data/polars/` keeps 7 XFOIL run logs (four with a machine path).
- The examples are in two places (`PAIN.jl/examples/` and `example_cases/`), and two data folders are named in another
  style (`data/NASA_CR-158919`, `data/NASA_CR-159124` beside `data/cr172428`, `data/cr3813`).

**Decided (author 2026-12-17).**
1. README: rewritten short (what it is, install, the window, a run, where the results and documents are, the current
   counts); its old status table moves to the history, nothing lost.
2. Documents: current against history. `docs/` keeps what a reader needs now; the plan, the completed phases, the
   issues, the validation history, the specs and the hand-written reports move to `docs/history/`. Every link, CLAUDE.md,
   the site builder, the code and the tests follow.
3. Clutter, all four: remove the answered diagnostic runners (kept in git history), remove the tracked logs, one
   examples folder, one style for the data folders (`cr158919`, `cr159124`).
4. No licence: a tool for the author's own use ("this is a tool that im working on for myself so no license is needed").

**Done when.** The README is short and current; `docs/` holds only current documents and `docs/history/` the rest; no
answered runner, log or second examples folder remains; the touched tests and checks pass; nothing in a recorded result,
criterion or verdict changes (moves and renames only).

---

## ISSUE-057: NASA's deck ends at 5000 Hz, but the 5 kHz band's exact centre is 5039.7 Hz

**Status:** closed 2026-12-16 by option 1 (author: "can you start the first option" and "until all options are done",
after Claude proposed option 1 with the User Manual checked first): the manual gives cards 22–30 one value per band, as
cards 12–18 (pp. 30–32), so a table given per band holds each row across its band; record in `COMPLETED_PHASES.md`
§8dh. Opened 2026-12-16, found while re-running the cases after the default insulation became NASA's per-band PF-105
deck and the default bands became the deck's 21 (author's decisions of 2026-12-16).

**What is wrong.** The deck (CR-172428 App. D, cards 22–33) gives one row per band at the band's nominal centre,
50 … 5000 Hz. The code reads it as a curve in frequency (`insulation_properties`, log-f interpolation between rows) and
stops outside [50, 5000] Hz unless extrapolation is on. The top default band is centred at 1000·2^(7/3) = 5039.7 Hz,
with edges up to about 5.6 kHz, so a lined run that evaluates the lining at that band's exact centre or edges stops.
CR3813_TRIM_PASSIVITY_CHECK, which swept 100–6300 Hz (Fig. A-2's range), stopped there; it now sweeps the bands inside the table
(50 Hz–4 kHz, 19/19 passive). No case with a verdict reaches it (all were re-run on 2026-12-16 without error).

**Proposed actions (the author decides).**
1. Read the deck the way PAIN reads its per-band cards: a band's row holds for every frequency in that band (look up the
   band holding f, as the per-band η cards do), so the table covers 44.5 Hz–5.6 kHz. Needs the User Manual's reading
   checked first (pp. 29–30).
2. Hold the end rows constant within half a band past each end.
3. Leave it: an error, unless extrapolation is on (X-EXTRAP).

**Test tied to this issue.** A lined run whose bands include 5 kHz must give the lining at 5039.7 Hz from the 5000 Hz
row (action 1 or 2), and fail if it stops or extrapolates.

## ISSUE-056: every run scales the computed outside field to NASA's Table 8 peaks unless a project turns it off

**Status:** closed 2026-12-16 by option 1 (author: "can you start the first option", after Claude proposed option 1):
the scaling is off unless a project turns it on, in the code and the window; record in `COMPLETED_PHASES.md` §8dg.
Opened 2026-12-10, found while rewriting the methodology's Stage 1 (author: "the methodology steps need to be more
thorough as to how things are calculated").

**What is wrong.** `propeller_freefield_grid` (`src/propeller_ccblade.jl`) reads `anopp_table8_calibrate` from the
project and defaults it to *true*; the window's field "Scale to ANOPP Table 8 peaks" defaults to on as well. When on,
`apply_table8_calibration` multiplies each of the first five tones, at every skin point, by the factor that makes its
peak on the line nearest the propeller equal the peak NASA measured for its 0.762 m test propeller (CR-3813 Table 8),
up to ±20 dB. That matches the field to one propeller's measurement whatever propeller is run. The built-in project
(the scale Hartzell project since 2026-12-10) does not turn it off, so the window's default run is scaled. The removed
generic twin turboprop project turned it off.

**Why it matters.** For any propeller but NASA's test propeller, the scaled field is not a prediction: its peak levels
are NASA's measured ones. No case with a verdict runs this path (the aircraft runs carry no verdict), so no verdict is
affected; the numbers a user sees in the window are.

**Proposed actions (the author decides).**
1. Default it to off in the code and the window; keep it as an option for reproducing NASA's test propeller.
2. Keep it on but show it in the window's result ("scaled to NASA's Table 8"), so a user sees the levels are scaled.
3. Remove it.

**Test tied to this issue.** With the option at its new default, a run of a project that does not mention it must not
call `apply_table8_calibration` (its notes carry no "Table8 peak-cal"); it fails if the scaling still applies.

## ISSUE-055: the user guide starts with the method, not with how to use the program window

**Status:** closed 2026-12-10 (author: "step 4 should either be yes combine to methodology if not in methodology
or just ocmplete removal can you complete this issue"); what was done is in `COMPLETED_PHASES.md` §8da. Opened the same
day (author: "for user guide page i think sections 1.1-6 are all methodology oriented not really showing the user how to
use the program i think step by stpes of using the gui should come first with figures like Every input and its source etc
should be prioritized on how to input hsow pics and the sources of each as well and go down the pipeline"). Step 4: the run on NASA's test article was not on the methodology page (it had no figures), so it moved there,
under the stages it shows; its "Things to try" (edits to a script) was dropped from the site.

**What is wrong.** The user guide page (`site/build_site.jl`, `page_user_guide`) opens with "Running NASA's test
article", sections 1.1 to 1.6, lifted from Part 1 of `docs/WALKTHROUGH.md`. Those sections explain the method stage by
stage (grid, blocking, blocked pressure, modes, Eq. 8): that belongs with the methodology, not with how to use the
program. How to use the window comes second, and only as the README's table of tabs, with no pictures. The table of
every input and its source comes third.

**Proposed action.**
1. Put a step-by-step guide to the program window first, following the pipeline in order: open the window, then the
   inputs for each stage (propeller and source, then blocking, cabin, structure, trim and loss), then run and read the
   results.
2. Show a screenshot of the window at each step, with the inputs on that tab marked.
3. Under each step, give that tab's inputs with their units, defaults and sources, taken from the "Every input and its
   source" table in `docs/INPUTS_AND_SETTINGS.md`, so the source sits next to where the input is typed. The full table
   stays in one place, not repeated.
4. Move "Running NASA's test article" (1.1 to 1.6) after the window guide, or to the methodology page if it repeats
   what is there; do not keep it in both.
5. Screenshots go in the repo as figures; decide how they are made so they can be taken again when the window changes.
6. While there: the built-in project heading in `INPUTS_AND_SETTINGS.md` still says "Cabin_Noise's generic twin
   turboprop", but Cabin_Noise was removed on 2026-11-30.

**Done when.** The page opens with the window guide in pipeline order, every step has a screenshot and its inputs with
sources, and no section repeats another page.

## ISSUE-054: case IDs do not say which report they come from or what they are compared with

**Status:** done 2026-12-16 (author: "can you start the first option" and "until all options are done"); record in
`COMPLETED_PHASES.md` §8dj. All 101 registered IDs renamed everywhere but this section (mapping below). Opened 2026-12-10
(author: "many of these case id's are very unintuitive like APPB being tied to CR-172428 etc like appb could be appendix
b to anything else"; then "dont make any changes just yet i only want to flag issues").

**What is wrong.** About 120 case IDs are hard to read without the case record open. Examples: `APPB_*` (Appendix B of
CR-172428, but the ID does not say which report), `T1` and `T2`, `E18_TONES`, `MRP_APPD`, `R172428_ETAT2` (the trim
setting, not what it is compared with). The ID is what a reader sees first in the code, the case records, the status
page, the site and the window.

**Decision (author 2026-12-10).** Rename every ID everywhere, with no lookup table from old names to new ones.

**Proposed action.**
1. Name scheme: source report, then what the case covers, then what it is compared with, for example
   `CR172428_APPB_DAMPING`, `MERLIN_FLIGHT10_TONES_2TO4`. Check each name against its case record before renaming.
2. One mapping list (old → new) goes in this issue when it is done, for readers of old commits, which keep the old names.
3. Rename in the code, tests, scripts, every document including the phase history and case records, and the keys in
   the recorded result files. Only the keys change; no number, criterion or verdict changes, which the rules allow
   because this issue names those files.
4. Replace whole words only: some IDs are parts of others (`T1` in `T1_APPB`, `E18` in `E18_TONES`). Rename the
   longest IDs first and check that no old ID is left.
5. Rebuild the site and the status page once, at the end.

**Test tied to this issue.** No new test. The existing validation testsets and a run of every case must give the same
numbers and verdicts as before the rename, and a search for each old ID must find nothing outside old commits.


**Mapping (old → new, 2026-12-16).** For readers of commits before 2026-12-16, which keep the old names. The scheme: the
source report (CR3813, CR172428, CR178004, CR158919, CR172490, TP1964, TP2444, NACA996 for NACA Report 996, PEREIRA,
RP1218, TN1546, MANUAL for the User Manual, CODE for a check with no report), what the case covers, then what it is
compared with (VS_MEAS a measurement, VS_PAIN PAIN's printout, VS_NASA_PRED another NASA prediction, VS_HAND a hand or
closed form, CHECK or IDENTITY a property or an input check, DISPLAY no comparison). Retired cases (for example
`R172428_CODE_DECK`, `FLIGHT_MODES_P2`, the `_UNSCALED` cases) keep their names in the history: they are no longer cases.

| Old | New |
|---|---|
| `BLK_P68` | `CR172428_P68_BLOCKING_VS_PRINTED` |
| `E12_BLOCK` | `CR3813_FIGE12_BLOCKED_SPL_VS_PAIN` |
| `MRP_APPD` | `CR3813_APPD_SOLVER_VS_TABLED1` |
| `CYL2D_C1` | `CR3813_CABIN_MODES_VS_TABLEC1` |
| `CYL2D_PRINTED` | `CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN` |
| `CABIN_FREQ_PRINTED` | `CR172428_CABIN_FREQ_341MPS_VS_PAIN` |
| `E14_LOSS` | `CR3813_FIGE14_CABIN_LOSS_VS_PAIN` |
| `E15_STRUCT_LOSS` | `CR3813_FIGE15_WALL_LOSS_VS_MEAS` |
| `E21_E22_NR` | `CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS` |
| `T1_APPB` | `CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS` |
| `T1_MEAS_DAMPING_APPB` | `CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS` |
| `NR_TP1964` | `TP1964_NR_VS_MEAS` |
| `NR_TP1964_REF2` | `TP1964_NR_VS_NASA_PRED` |
| `NR_TP1964_XOVER` | `TP1964_NR_CHANGEOVER_VS_MEAS` |
| `NR_TP1964_XOVER_REF2` | `TP1964_NR_CHANGEOVER_VS_NASA_PRED` |
| `NR_PROP_TP2444` | `TP2444_PROP_NR_VS_MEAS` |
| `E22_HF_CODE` | `CR3813_FIGE22_HF_NR_VS_PAIN` |
| `APPB_EPS_N` | `CR172428_APPB_CABIN_EPS_VS_PAIN` |
| `APPB_ETA_N` | `CR172428_APPB_CABIN_ETA_VS_PAIN` |
| `APPB_ETA_RPP` | `CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN` |
| `R996_FIG10_FLAT` | `NACA996_FIG10_BLOCKING_FLAT_VS_MEAS` |
| `R996_FIG10_CIRC` | `NACA996_FIG10_BLOCKING_CIRC_VS_MEAS` |
| `R172428_ETAT2` | `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` |
| `APPB_ETA_N_T2` | `CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN` |
| `APPB_ETA_N_BAND` | `CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN` |
| `APPB_ETA_N_T2_BAND` | `CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN` |
| `R172428_CODE_DEFAULT` | `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` |
| `FLIGHT_MODES` | `CR172428_MERLIN_STRUCT_MODES_VS_PAIN` |
| `FLIGHT_ETA` | `CR172428_MERLIN_WALL_ETA_VS_PAIN` |
| `FLIGHT10_REPRO` | `CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN` |
| `FLIGHT10_H234` | `CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN` |
| `AC_C695A_DBA` | `CR178004_C695A_CABIN_DBA_VS_MEAS` |
| `AC_C695A_TONES` | `CR178004_C695A_CABIN_TONES_VS_MEAS` |
| `AC_C695A_EXT` | `CR178004_C695A_EXTERIOR_TONES_VS_MEAS` |
| `AC_C695A_SEAT` | `CR178004_C695A_SEAT_TONES_VS_MEAS` |
| `POLAR_FIDELITY` | `TN1546_SECTION_POLARS_VS_MEAS` |
| `R172428_CODE` | `CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN` |
| `R172428_EXP` | `CR172428_LEVELS_VS_MEAS` |
| `R172428_ETA` | `CR172428_APPB_WALL_ETA_VS_PAIN` |
| `R172428_TRIM` | `CR172428_APPB_TRIM_FACTOR_VS_PAIN` |
| `R172428_DBA_CODE` | `CR172428_DBA_PRINTED_FORM_VS_PAIN` |
| `R172428_DBA_EXP` | `CR172428_DBA_VS_MEAS` |
| `R172428_DB_CODE` | `CR172428_DB_PRINTED_FORM_VS_PAIN` |
| `R172428_DB_EXP` | `CR172428_DB_VS_MEAS` |
| `POLAR_R996` | `NACA996_SECTION_POLARS_DISPLAY` |
| `POLAR_PER` | `PEREIRA_SECTION_POLARS_DISPLAY` |
| `R996_LOADS` | `NACA996_THRUST_TORQUE_VS_MEAS` |
| `PER_LOADS` | `PEREIRA_THRUST_TORQUE_VS_MEAS` |
| `R996_FIG14` | `NACA996_FIG14_HARMONICS_VS_MEAS` |
| `R996_FIG12` | `NACA996_FIG12_HARMONICS_VS_MEAS` |
| `R996_FIG13A` | `NACA996_FIG13A_H1_VS_MEAS` |
| `R996_FIG6` | `NACA996_FIG6_RMS_VS_MEAS` |
| `R996_FIG7` | `NACA996_FIG7_LOADING_TREND_VS_MEAS` |
| `BBN_CIRC` | `CR158919_CIRC_PHASE_VS_MEAS` |
| `R996_PHASE` | `NACA996_P12_PHASE_VS_MEAS` |
| `PER_FIG7` | `PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS` |
| `PER_FIG8` | `PEREIRA_FIG8_DIRECTIVITY_VS_MEAS` |
| `PER_FIG9` | `PEREIRA_FIG9_HARMONICS_VS_MEAS` |
| `AC_CABIN_DEMO` | `CODE_AIRCRAFT_DBA_BAND_SUM_CHECK` |
| `BBN_KIN` | `CR158919_PHASE_KINEMATICS_VS_HAND` |
| `BEMT_HAND` | `CODE_BEMT_VS_HAND` |
| `BEMT_HAND_TIP` | `CODE_BEMT_TIP_LOSS_VS_HAND` |
| `BEMT_INTEGRALS` | `CODE_BEMT_INTEGRALS_CHECK` |
| `BEMT_MOMENTUM` | `CODE_BEMT_MOMENTUM_IDENTITY` |
| `BEMT_SIMILARITY` | `CODE_BEMT_SIMILARITY_IDENTITY` |
| `BLK_GAIN_MAP` | `CR3813_EQ43_GAIN_RANGE_CHECK` |
| `BPM_RP1218` | `RP1218_BPM_VS_NASA_CODE` |
| `CABIN_GEOM_HAND` | `CR3813_CABIN_GEOMETRY_VS_HAND` |
| `CYL2D_GRID_CONV` | `CR3813_CABIN_MODES_GRID_CONVERGENCE` |
| `F1A_CHORDWISE` | `NACA996_F1A_CHORDWISE_VS_COMPACT` |
| `F1A_GUTIN` | `CODE_F1A_VS_GUTIN` |
| `F1A_GUTIN_ANGLES` | `CODE_F1A_VS_GUTIN_OFF_PLANE` |
| `F1A_GW_FLIGHT` | `CODE_F1A_VS_GARRICK_WATKINS` |
| `F1A_INDEP` | `CODE_F1A_VS_INDEPENDENT_F1A` |
| `F1A_PLANE_PEAK` | `MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK` |
| `F1A_PROPERTIES` | `CODE_F1A_PROPERTIES_CHECK` |
| `F1A_THICKNESS` | `CODE_F1A_THICKNESS_VS_COMPACT` |
| `HF_MASSLAW` | `CR3813_EQ20_MASS_LAW_VS_HAND` |
| `ISO_BB_BAND` | `CODE_BROADBAND_BAND_VS_CLOSED_FORM` |
| `ISO_BLOCKING` | `CR3813_EQ43_BLOCKING_GRID_IDENTITY` |
| `ISO_CYL2D_BOUNDARY` | `CR3813_CYL2D_BOUNDARY_CHECK` |
| `ISO_CYL2D_EXACT` | `CR3813_CYL2D_VS_EXACT_CIRCLE` |
| `ISO_FF_CONV` | `CODE_FREEFIELD_CONVERSION_IDENTITY` |
| `ISO_GEXT_LINE` | `CODE_GRID_EXTENSION_LINE_IDENTITY` |
| `ISO_JOINT_ACC` | `CR3813_JOINT_ACCEPTANCE_VS_QUADRATURE` |
| `ISO_MODAL_DENSITY` | `CR3813_MODAL_DENSITY_VS_COUNT` |
| `ISO_SIL` | `CODE_SIL_VS_HAND` |
| `ISO_TABLE8` | `CR3813_TABLE8_SCALING_IDENTITY` |
| `LOUDEST_PT_GRID` | `CR3813_EQ8_POINT_FORM_CHECK` |
| `MRP_D1` | `CR3813_TABLED1_TRANSCRIPTION` |
| `MRP_INPUT_QA` | `CR3813_APPE_STRUCT_INPUTS_CHECK` |
| `MRP_TRUNC` | `CR3813_APPD_SHAPES_TRUNCATION_CHECK` |
| `NR_BAND_HAND` | `CR3813_EQ17_18_NR_BAND_VS_HAND` |
| `PAIN_INPUT_ECHO` | `MANUAL_CABIN_INPUTS_CHECK` |
| `R172428_TRIM_DECK` | `CR172428_APPD_DECK_TRIM_VS_PAIN` |
| `SHARP_PANEL_D_SHAPE` | `CR172490_PANEL_D_SHAPE_VS_DESIGN` |
| `SRC_PASSTHROUGH` | `CODE_SOURCE_PASSTHROUGH_IDENTITY` |
| `TRIM_CLOSED` | `CR3813_TRIM_VS_CLOSED_FORM` |
| `TRIM_INPUT_QA` | `CR3813_PE9_TRIM_INPUTS_CHECK` |
| `TRIM_PASSIVITY` | `CR3813_TRIM_PASSIVITY_CHECK` |
| `UT_GRID` | `MANUAL_FIG3_GRID_CHECK` |

## ISSUE-053: the skin grid's length is set by hand; nothing checks that a long cabin is covered

**Status:** closed 2026-12-16 by option 2, the check only (`COMPLETED_PHASES.md` §8di); its step 3 was done on 2026-12-17:
on the ATR 72-500 baseline the 40 × 19 grid holds (8.89 m of the 17.95 m cabin and 180°; the skin past the aft edge,
38.8 dB below the peak, could add at most 0.004 dB to H1, against the 0.5 dB limit; both engines alike; no warning).
Option 1, extending the grid by itself, was not chosen then; it was added on 2026-12-21 as an opt-in setting, off by
default (`grid_auto_grow`; author: "yes contiunue fixing the tool until there is nothing open"; report
`issue053_grid_growth_2026-12-21.md`, `COMPLETED_PHASES.md` §8ea). Opened 2026-12-10 (author: "flag that in
one of the issues that needs to be addressed").

**What is wrong.** PAIN samples the outside pressure on a patch of the skin around the propeller: 16 stations along the
fuselage and 10 lines around it, at a spacing of πa/18 and 10° (User Manual §3). The modes and their coupling already
use the whole length (structural modes sin(Mπx/L) over L, cabin modes cos(qπx/L_c) over L_c, Eq. 57 normalized by L),
but the force on each mode (Eq. 42) is summed only over the patch: skin outside it carries no pressure. On a long cabin
the patch can leave out pressure that still matters, and the code only warns when stations fall off the cylinder; it
does not say when the patch is too short or too narrow.

**What NASA does.** PAIN does not scale the grid to the whole fuselage. The grid is fixed at 16 × 10 with its spacing
tied to the radius; on NASA's own test article (a = 0.508 m, L = 1.83 m) it spans 16 × 0.0887 m = 1.42 m of the 1.83 m
and 90° of the circumference. Stretching the stations over the whole length would change the cell area ΔA = (πa/18)²
that Eq. 42 uses and coarsen the sampling, so it is not the fix.

**Evidence.**
- Phase 131 (COMPLETED_PHASES §8bu, 2026-11-05) extended the grid at the same spacing on the built-in 22.7 m cabin until
  the next step changed H1 and dB(A) by less than 0.5 dB: 16 × 10 (3.7 m, 90°) 83.0 dB(A); 40 × 19 (9.2 m, 180°)
  85.9 dB(A); 56 × 19 (12.9 m) 85.9 dB(A), H1 changed by 0.02 dB. Most of the rise came from the arc (lines past the
  propeller's geometric shadow), 0.6 dB(A) from the length.
- That check was made for the built-in project only. The ATR 72-500 example uses the same 40 × 19 without its own check;
  any other aircraft has to repeat it by hand through the grid settings (`settings.grid_k_max`, `grid_k_p`,
  `grid_ell_max`).

**Affected.** Aircraft runs only (the window, project files, the ATR 72-500 example). NASA's validation cases keep the
16 × 10 grid their cabins were written for, as PAIN ran them; no verdict changes.

**Proposed action (author's choice).**
1. A run option that extends the grid at PAIN's spacing, in stations and lines, until the next step changes every tone
   and the dB(A) by less than a stated amount (Phase 131's rule: 0.5 dB), reports the grid it stopped at, and stops at
   the cabin's ends and at 180°. Default off, so NASA's cases are unchanged.
2. Or a check only: after a run, report how much of the cabin length and circumference the grid covered and the level
   on its outer stations against its peak, and warn when that edge level is not well below the peak.
3. Either way, re-run the ATR 72-500 example once with the check and record whether 40 × 19 holds there.

**Test tied to this issue (author 2026-12-10: "ensure that a test case is tied to that").** Written with the fix, in
`PAIN.jl/test/unit/` (a unit test, not a validation case: a grid-convergence check compares the code with itself, which
is verification and carries no verdict under the rule of 2026-10-29). It must fail if the behaviour is wrong:
- On a long, wide cabin whose skin pressure still matters past the 16 × 10 patch (a synthetic free field that falls off
  slowly along the fuselage), the option extends the grid beyond 16 × 10, at the spacing πa/18 and 10°, and stops
  only when one more step changes every tone and the dB(A) by less than the stated amount; it fails if the grid stays
  at 16 × 10 or if the spacing changes.
- **Against NASA (author 2026-12-10: "it fails if you read different levels from nasa when youre scaling up the
  grid").** The cases that compare cabin levels with what NASA's program printed are re-run with the option on:
  `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` (test article, trim loss factor 2.0, Table 12) and `CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN` (Merlin IVC flight run 10,
  Table 23). The test fails if any level moves further from NASA's printed value than in the recorded 16 × 10 run, or
  if either case's count within its own tolerance drops. NASA prints its skin field only on its own grid, so past it
  there is no input and the levels should not move; this guards the agreement with NASA but cannot by itself show
  that the extension works on a long cabin, which the first test does.
- For option 2 (the check only): the warning appears on the long cabin above and not on NASA's test article.
The issue closes only when this test exists and passes.

---

## ISSUE-052: CR3813_APPD_SOLVER_VS_TABLED1's 32/32 rests on a floor form chosen by matching Table D-1

**Status:** closed 2026-12-01 by option 1 (author: "ok now do whats logical to mrp appd"). `CR3813_APPD_SOLVER_VS_TABLED1` is in `INFORMATION_ONLY_CASES` under the independence rule, reason "calibrated: … selected by matching Table D-1 …"; its snapshot row was re-run (no verdict, 32/32 shown) and the status pages and coverage chart regenerated: 19 cases with a verdict, 14 met, 5 not met. The floor form stays the default. Record: `COMPLETED_PHASES.md` §8cx. Recorded 2026-12-01 by Claude during the label check of ISSUE-051 (author: "check for any wrongfully labeled cases"; then "ensure you are writing issue cases not enforcing changes").

**What is wrong.** `CR3813_APPD_SOLVER_VS_TABLED1` (fuselage modes against CR-3813 Table D-1) is on the chart, met 32/32. It reaches that only with the floor stiffness and mass kept diagonal per spanwise term (`floor_cross_terms=false`). The only evidence that NASA's program used that form is that it reproduces Table D-1, the data the case is compared with.

**Evidence.**
- App. D prints the stiffness as the full integral K = ∫[GN]ᵀ[D][GN] dS (Eq. D.14) and the mass as M = ∫ρ[N]ᵀ[N] dS. Both include the cross terms between floor functions of different parity, which are not orthogonal on the floor width. No page read says NASA kept only the diagonal.
- Phase 80a found the diagonal form as a defect against the plate closed form and added the cross terms. Phase 80c then found that "Table D-1 is reproduced only with" the diagonal form, and production went back to it (author 2026-10-29: "the same function as PAIN"; `COMPLETED_PHASES.md` §8x).
- CLAUDE.md: never "select any … option … using the data a test case is compared against".
- Run once on 2026-12-01 (NASA's deck, the case's own pairing): diagonal form 32/32 within 5 % (32 shape partners, largest error 0.01 %); with the cross terms as App. D prints them 13/32 (19 shape partners, median error 1.7 %, largest 10.3 %), not met.
- Against it: one two-way choice reproduces 32 frequencies within 0.012 % and the shapes in Table D-1's order, which is hard to get by chance. The choice is very likely right; the issue is what the case can claim.
- **Class (added 2026-12-01, author asked "is mrp appd calibrated").** Calibrated under ISSUE-051's labels: an option selected by the compared data, with no page that states it. `CR172428_APPB_WALL_ETA_VS_PAIN` differs: its fix rests on the User Manual (§5.4.3, a card η_r is η_r^struc only) and App. B only showed where to look, so it is "fixed using its own data". The diagonal form is a limitation of PAIN's method that the code copies on purpose (METHODOLOGY, `MRP_COUPLED_LIMITS`), not a defect of this code.

**A held-out test exists.** `CR172428_MERLIN_STRUCT_MODES_VS_PAIN` runs the same solver and the same diagonal form (the default) on NASA's Merlin IVC deck against PAIN's printed mode list (CR-172428 App. C). Its criterion was fixed on 2026-10-30, after the form was chosen, and it is met 200/221 (frequencies 220/221 within 2 %). So the form already has a verdict on data it was not chosen from.

**Proposed action (author's choice).**
1. Take `CR3813_APPD_SOLVER_VS_TABLED1` off the chart with the reason "calibrated: the diagonal floor form was selected by matching Table D-1; `CR172428_MERLIN_STRUCT_MODES_VS_PAIN` tests it held out". The setting stays the default either way. The same rule took `CR172428_APPB_WALL_ETA_VS_PAIN` off on 2026-11-12. The chart would read 14 met, 5 not met. Or:
2. Keep the verdict and state the choice in the case record, if the author judges a one-bit choice matching 32 frequencies to 0.012 % to be reproduction rather than calibration.

**Checked in the same pass and found clean (no change proposed).**
- `NACA996_FIG12_HARMONICS_VS_MEAS`, `NACA996_FIG13A_H1_VS_MEAS`, `NACA996_FIG14_HARMONICS_VS_MEAS`, `PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS`: met after Phases 69 (code defects found in an audit; N_crit fitted to TN 1546, not to these figures), 72 (observer sign from AcousticAnalogies, Pereira Fig. 2b and Report 996 p. 6; it made Fig. 14 worse, 20 → 14) and 76 (thickness term on, author's physics decision; area from the section coordinates).
- `CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN`: deck table selected by NASA's printed trim admittances (other data), 341 m/s from CR-3813 Table C-1 (another report), floor-term sign from CR-172428 App. A item 2 (NASA's own note of the sign misread). The App. B 4000 rpm pairs that confirmed that sign are also among this case's compared pairs, but the sign itself is documented.
- `CR172428_MERLIN_STRUCT_MODES_VS_PAIN`: met after three transcription misreads were corrected against the page (third reading blind).

---

## ISSUE-051: "Post-hoc" means two things in the record, and several labels say the wrong one

**Status:** closed 2026-12-01 (author: "do it"). The proposed labels below were adopted and applied to every current-facing text: CLAUDE.md (rule and checklist step 2), `VALIDATION_GUIDELINE.md`, `METHODOLOGY.md`, `CASE_RECORDS.md`, README, the case labels and reasons in `PAIN.jl/src`, the tests that check them, and the regenerated status pages. `independence_rule` now keys on reasons that start "fixed using its own data:" or "calibrated:". Dated history keeps its wording, with a note that "post-hoc" there means timing unless it says calibrated. No verdict changed by this issue; `CR3813_APPD_SOLVER_VS_TABLED1` left the chart through ISSUE-052. Record: `COMPLETED_PHASES.md` §8cy. Was: open, waiting for the author's decision. Recorded 2026-12-01 by Claude at the author's request. Author, 2026-12-01: "i think calibrated should be separate than post hoc and i assumed post hoc meant it was calibrated the whole time".

**What is wrong.** CLAUDE.md says a value chosen after seeing a result makes the result "post-hoc (calibrated), not a pass", so the word reads as calibrated. The records use it mostly for timing: the earlier result was known when a fix was made, even when the fix came from a source page or a code defect and nothing was chosen from the compared data. A reader cannot tell a calibrated result from an honest re-run.

**Proposed labels.**

| Label | Meaning | Verdict |
|---|---|---|
| (none) | met after a fix that rests on the sources or a code defect; the first result stays on record | yes |
| fixed using its own data | a real fix, but found or chosen by comparing with this case's data; a held-out case must carry the verdict | no |
| calibrated | a value fitted to, or selected by, the compared data | no |
| criteria set after results | the criterion was written after the result was seen | case by case |

**Labels that say the wrong thing today.**

| Case | Label now | Proposed | Why |
|---|---|---|---|
| `NACA996_FIG12_HARMONICS_VS_MEAS`, `NACA996_FIG13A_H1_VS_MEAS`, `NACA996_FIG14_HARMONICS_VS_MEAS` (chart, met) | "calibrated loads" | measured loads | The loads are set to the measured thrust and torque (RM L51C27, Report 996), a measured input; nothing is fitted to the compared noise levels |
| the same three, and `PEREIRA_FIG8_DIRECTIVITY_VS_MEAS`, `PEREIRA_FIG9_HARMONICS_VS_MEAS`, T1, T2 and others | "amplitude convention fixed 2026-10-21, post-hoc" | amplitude convention fixed 2026-10-21 (I-17) | The convention comes from CR-3813 Eqs. (28)–(31) and User Manual card 38 |
| `CR172428_APPB_WALL_ETA_VS_PAIN` (off the chart) | reason starts "post-hoc:" (`independence_rule` keys on it) | "fixed using its own data:" | The ISSUE-032 fix is a real defect, found by comparing with App. B; `CR172428_MERLIN_WALL_ETA_VS_PAIN` tests it held out |
| `CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN`, `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` (diagnostic) | "post-hoc" | calibrated | The η_n rule was read from the App. B values it is compared with |
| `NACA996_THRUST_TORQUE_VS_MEAS` (chart, not met) | "post-hoc (criteria registered after the loads were computed)" | criteria set after results | The criterion was written after the loads were seen; the case is not met, so no pass rests on it |
| `CYL2D_WEYL` (information) | "2026-10-28, post-hoc" | criteria set after results | The surface-term criterion was written after the counts were known |
| `CR3813_CABIN_MODES_VS_TABLEC1` (chart, met) | "ratio form 2026-10-21, post-hoc" | criterion restated after the first run to remove a fitted value; tolerance unchanged | 341 m/s was back-solved from Table C-1; the ratio form does not depend on it |
| `CR158919_CIRC_PHASE_VS_MEAS` (information) | "post-hoc: pair convention … found after … FAIL" | no label | The convention is from CR-158919 §3.4 / Table 8 |
| `CR3813_APPD_SOLVER_VS_TABLED1` (chart, met) | "re-run post-hoc … nothing chosen or fitted" | calibrated (ISSUE-052) | The floor form was selected by matching Table D-1 |

**Where the change would go.** The CLAUDE.md rule and checklist step 2, the rule text in `VALIDATION_GUIDELINE.md` and `METHODOLOGY.md` (§ on read-only cases), the case records (`CASE_RECORDS.md`), the labels and reasons in `PAIN.jl/src` (shown in the GUI), the tests that check those strings (`runtests.jl` CR158919_CIRC_PHASE_VS_MEAS label, `test_validation_framework.jl` independence rule), and the generated status pages. The dated history (`COMPLETED_PHASES.md`, this file, `VALIDATION_HISTORY.md`, phase reports, test comments) keeps its wording, with one note that there "post-hoc" means timing unless it says calibrated.

**Not changed by this issue.** No verdict changes, except through ISSUE-052.

---

## ISSUE-050: SAE 830733 is not read

**Status:** closed 2026-11-24: the author cannot get the paper ("nevermind i dont think i can access those papers"), so the inputs could not be found (rule of 2026-11-14). The four AC_C695A cases stay without a verdict. Was: open, waiting for the author's copy. Recorded 2026-11-23 by Claude, at the author's request ("i can get it myself bring it as an issue").

**What is missing.** SAE 830733, *Acoustic evaluation of three turbo propellers* (1983), reports near- and far-field noise of three propellers flown on a Commander 695. It is behind a paywall, so only its abstract was read in the search of 2026-11-23 (ISSUE-046). It is the one source on that list not read. Whether it prints the blade is not known.

**Affected cases:** the four Commander 695A cases without a verdict, `CR178004_C695A_CABIN_DBA_VS_MEAS`, `CR178004_C695A_CABIN_TONES_VS_MEAS`, `CR178004_C695A_EXTERIOR_TONES_VS_MEAS` and `CR178004_C695A_SEAT_TONES_VS_MEAS`. They lack:
- the 695A blade: width, thickness, twist and sections against radius;
- the cabin cross-section (the width);
- the stiffener section properties.

**What it needs.**
1. The author brings the paper into `references/`.
2. Claude reads it for those inputs. Also wanted: which of the three propellers is CR-178004's Dowty Rotol blade, and its operating conditions (power, speed, altitude).
3. Any input found is transcribed in two passes and checked against the paper's own arithmetic, as for Report 1377.
4. The rule of 2026-11-14 applies: if it is not the exact data (another propeller, or a blade only sketched), the ticket closes with "inputs could not be found".

If inputs are found, the rule for each case's verdict is written and committed before any re-run, as for Phase 156b. The cases' present results are not a guide to it.

**Closed 2026-11-24.** The paper was not read. Nothing changed.

**Read 2026-11-30 (the author found a copy; it is not in the repository, SAE copyright).** Gregorek, Woan, Korkan, SAE 830733, 1983, 13 pages. It does not change the closure.
- **It is a different flight program from CR-178004.** Ohio State and NASA Lewis flew a prototype Commander 695 with no interior soundproofing. Three experimental 2.69 m three-blade propellers were fitted in turn to the left engine: 101/16 (NACA 16 sections), 96/GAW (GA(W)-2) and 83/ARA (ARA-D). None is named as CR-178004's Dowty Rotol production propeller.
- **No cabin width and no stiffener sections.** There are two cabin microphones only; Fig. 3 gives their places.
- **The blades are only partly printed.**
  - Printed: blade angle and thickness ratio against radius (Fig. 5, plotted), activity factor, and airfoil family.
  - Not printed: the chord along the radius (Fig. 5 is an unscaled sketch) and the camber along the radius.
  - NASA TM-81745 (Jeracki, Mitchell, 1981) tested half-scale models of the same three blades. It adds one integrated design lift coefficient and t/c at 0.75 R per blade (Table I), not the distributions.
  - The blade angle in flight was estimated from torque and rpm; there was no blade-angle instrument (p. 2).
- **Levels.** The tables give overall dB(L) and dB(A) at the boom microphone (2.03 m from the axis, 0.28 m behind the disk, under the wing). Harmonic levels are only plotted (Figs. 10–14).
- **The full tables** ("Acoustic Measurements of Three Turbo-Propellers – Data Report", NASA CR, "to be published 1983") were not found on NTRS on 2026-11-30.

So it is not a source for the AC_C695A cases. A near-field comparison of its own propellers would need the chord and camber assumed, so it would carry no verdict (rule of 2026-11-14, Phase 156b). It is not opened as a case.

**Search ended 2026-11-30 (author: "no it sounds impossible to get that data").** Korkan and Gregorek's NASA paper on the same blades (NTRS 19800013859) was also checked: no chord along the blade. The full blade drawings would be held only by Ohio State or NASA Glenn. No further search for the Commander 695 blades is planned.

**A link the author sent, checked 2026-11-30.** NTRS 19800014822 is NASA CR-159667 (Brooks, Metzger, 1980), *Acoustic test and analysis of three advanced turboprop models*, not SAE 830733. It is about three 0.62 m prop-fan models (SR-1, SR-2, SR-3) in a wind tunnel, run with two or four blades, Mach 0.2–0.32. It has no Commander 695, no cabin and no structure. It does not print the blade geometry either: it refers to Hamilton Standard's design reports (its Refs. 2-1 to 2-3) for that. It is not a source for this ticket or for the turboprop gap (ISSUE-046), and it was not saved to `references/`.

**Another route, checked and not taken.** The cabin cases could start from CR-178004's measured exterior tones (App. A) instead of the computed propeller field. That removes the blade input, but the cabin width and stiffener sections are still not printed, so the cases would still carry no verdict.

---

## ISSUE-049: Report 1377 ground rows, static thrust at part power and the higher harmonics behind the disk

**Status:** closed 2026-11-23: cannot be tested on these data (below). Recorded 2026-11-23 by Claude, from the ISSUE-048 ground-test diagnostic (`history/reports/issue048_r1377_ground.md`). Nothing was tested. Both findings come from a run whose rule asked another question, so neither carries a verdict.

**What was found.**
- **Thrust.** With the blade angle set so that the computed shaft power equals the printed engine power, the code's static thrust over the printed thrust is:
  - 1.05–1.07 at 1,030 hp;
  - 1.16–1.18 at 1,200 hp;
  - 1.24–1.36 at 960 hp;
  - 1.63–1.81 at 570–710 hp;
  - 1.24 for the rectangular blade.
  - The printed thrust per horsepower falls from 2.7 lb/hp at 1,030 hp to 2.6 lb/hp at 570 hp. The code's rises from 2.9 lb/hp to 4.7 lb/hp.
- **Harmonics behind the disk.** At x = −0.125 D the computed levels fall with harmonic order much faster than the measured ones. At 570 hp the fifth harmonic is 25 dB low; ahead of the disk the spread is a few dB.

**Candidates, none tested:**
- the printed power is engine power: the gearbox loss is not printed, and nor is the propeller's blade setting at part power;
- static inflow at low blade angle, where CCBlade's momentum balance is least certain;
- the thickness and loading near field behind the disk.

**What it needs:** a static test of the same propellers with the blade angle and shaft power printed, or a check of the static loads on another propeller whose static thrust and power are both measured.

**Closed 2026-11-23 (Claude, under the author's authority of that day, "keep going until the coverage map and issues are solved", and the rule of 2026-11-14, "if its not the exact data then just say inputs couldnt be found and move on").** These data cannot test either finding. Reasons, from the reports themselves:
- **Power is a setting, not a measurement.** TN 3417 (p. 4; the same airplane, boom and rectangular propeller) says the pilot set engine speed and manifold pressure "to the values given by the engine manufacturer's power curves". Report 1377 lists its recorded quantities as dynamic pressure, altitude, temperature, engine speed and manifold pressure. So the printed power is brake power from the power curves, at the engine, before the gearbox.
- **Thrust is not measured.** Neither report lists a thrust instrument or says how T was found. All 17 traverse rows print the same 2,800 lb.
- **The levels behind the disk may hold other noise.** The report's footnote a marks three ground rows as lost to "extraneous noise", and the engine's individual jet-ejector exhaust stacks sit behind the propeller. No background level is printed for the ground runs.

A stated limit: on Report 1377's data the static loads cannot be checked, and the levels of the higher harmonics behind the disk cannot be told apart from other noise. No other static test of these propellers was found. TN 4068 is superseded by Report 1377.

---

## ISSUE-048: in flight, the code is a median 6 dB above Report 1377's measured harmonic levels

**Status:** closed 2026-11-23: inputs could not be found to settle it (decision at the end of this entry); the ground-test diagnostic was run the same day and does not settle the question by its rule. Recorded 2026-11-22 by Claude (Phase 156b, under the author's authority of 2026-11-15 and the go-ahead of 2026-11-22). Report: `history/reports/phase156_r1377_flight.md`.

**What was found.** The one run of `R1377_FLIGHT` (not a case: no verdict by the input rule) puts this code a median 6.2 dB above the measured level of harmonics 1–5 at the boom microphone, 0.655 D from the axis (0.53 m from the blade tip): tapered blades +7.0 dB, rectangular +3.0 dB; 43 of 179 levels within ±3 dB. On the 117 levels of rows whose computed thrust is within 10 % of the printed thrust the code is still a median 6.3 dB high, so the blade-angle setting alone does not explain it. Thrust at the printed power, code / printed: 0.86–0.90 at M∞ 0.21–0.22, 1.04–1.10 at about 1,000 hp and M∞ 0.5, 0.26–0.52 on four tapered rows at part power or the highest propeller speed.

**Candidates, none tested** (testing them on these data now would be choosing after the result): the near field close to the tip, where the level falls fast with distance and the chordwise load distribution matters; the microphone boom and the airplane, which the report treats as free space; XFOIL polars at section Mach numbers up to 0.89; the airfoil family, which the report does not print.

**What it needs.** A data set that separates these: in-flight levels at more than one distance from the tip, or a propeller in flight with its sections printed. Any change found from these data is post-hoc for `R1377_FLIGHT` and would need a held-out test. Decision for the author: whether to search further or leave the limit as stated.

**Search, 2026-11-22 (Claude, at the author's request of that day: "research issue 48 as well").** Nothing was run or compared; this records the leads.

- **In hand and not yet used: Report 1377's ground tests** (Tables I and II, "Ground tests" blocks; also TN 3417, its tapered-blade forerunner, in `references/`). The same two propellers, airplane and boom microphone at y = 0.655 D, static: the tapered blade at about 1,030 hp traversed through 21 axial positions from x = +0.125 D to −0.125 D, and power steps of 570 to 1,200 hp at x = +0.125 D, 0, −0.125 D, with the measured static thrust printed for each row (Phase 156b read only the flight rows). They share the near tip, the boom and airplane and the unknown airfoil family with the flight rows, but not the forward speed, the section Mach numbers above about 0.7 or the outer blade unloading above the design speed. The code high by about 6 dB on the ground as well would point to the shared candidates; close to the ground levels would point to the flight-only ones. A comparison on these rows would carry no verdict under the same input rule (the airfoil family is still unprinted), so it is a diagnostic; its rule would be fixed before it runs, and a ground reflection would be one more unmodelled path.
- **What the report says itself** (Report 1377 pp. 8–9): the propellers were designed for flight Mach 0.5; above it the outer part of the blade unloads, and with the microphone near the tip the results "over emphasize" thickness noise against loading noise; its reference 6 puts the rectangular blade's thickness noise within 6 dB of its loading noise. This supports the near-field and load-distribution candidates; it is not a test of them.
- **Outside, not read:** NACA TN 4068 (the planform comparison, very likely the rectangular half of Report 1377, so probably no new data); the SR-3 propfan in flight (JetStar fuselage microphones, Learjet formation flights at several distances; NASA TM-82805 compares it with the 8 × 6 ft tunnel); the Propfan Test Assessment (SR-7L on a Gulfstream II, wing-boom and fuselage microphones; NASA CR-185138, CR-182278, AIAA-90-3953). The propfans are swept, at helical tip Mach 1.0–1.15, outside the turboprop range this ticket concerns, and whether their sections are printed is not known.
- Correction (2026-11-23): the tapered-blade traverse has 17 positions (x = +0.125 D to −0.125 D), not 21.

**Ground-test diagnostic: rule (fixed 2026-11-23 by Claude, at the author's go-ahead of 2026-11-22, "Yes, start 048"; before any polar, load or level was computed for a ground row).** A diagnostic: no verdict, not registered as a case; the runner is committed once with its result and removed in the next commit; the report is kept.
- **Question:** is the code as high above the measured levels on the ground as in flight?
- **Data:** Report 1377's ground rows, transcribed in two passes with no disagreement (`data/report1377/tables_I_II_ground.csv`; Table I, 29 rows, Table II, 3 rows). Compared: harmonics 1–5 wherever a level is printed (tapered: 25 rows, the traverse at 1,030 hp and the power steps of 570–1,200 hp at x = +0.125 D, 0, −0.125 D; rectangular: 3 rows at 1,030 hp).
- **Inputs:** as Phase 156b, unchanged: Fig. 2 blades, NACA 16-series sections, polar settings, gear 0.479, microphone at y = 0.655 D, blade angle set so the computed shaft power equals the printed power (same solver and range). Forward speed 0 (`allow_static=true`); air from the printed pressure and temperature. Table II prints no ground pressure: its rows use 2,116.2 lb/sq ft (standard sea level).
- **Polars:** the Phase 156b sets, plus the (Re, M) grid points that bracket each station's range on the ground rows (same bracket rule, no induction): 35 per tapered set and 17 per rectangular set, run with the same XFOIL settings and fill pass. They go into separate files `polars_<set>_ground.json` (the flight points plus the new ones); the flight files are not changed.
- **Checks** (how much an unprinted input moves the answer): four-digit sections; power ±5 %; for the rectangular rows, pressure ±3 %. The inboard design-lift check is not run (it moved flight levels by at most 0.12 dB).
- **Answer rule.** D = median of (code − measured), in dB, over the tapered ground levels on the shipped inputs; in flight, D was +7.0 dB for this blade.
  - D ≥ +4.0 dB: the code is high on the ground too, so the candidates shared by both (near field and chordwise loading, the boom and airplane, the airfoil family) carry most of the difference.
  - −2.0 ≤ D ≤ +2.0 dB: the flight-only candidates (forward speed, section Mach above about 0.7, outer unloading) carry it.
  - Anything else, or a check that puts D in another band: not settled.
- **Reported without a rule:** the rectangular rows; D on the rows whose computed thrust is within 10 % of the printed static thrust; computed against printed thrust; and the level along the traverse.
- **Not modelled:** a ground reflection. A reflection would raise the measured level, so it can only lower D; a small D is therefore weaker evidence than a large one.

**Ground-test result (2026-11-23; one run; `history/reports/issue048_r1377_ground.md`).**
- **Answer by the rule: not settled.** D = +1.81 dB over 99 tapered levels, inside the "flight-only" band. The power +5 % check puts D at +2.06 dB, 0.06 dB outside it.
  - The other checks: four-digit sections +0.79 dB; power −5 % +1.32 dB.
- **Reported without a rule:**
  - Rectangular blade: D = +0.81 dB (13 levels).
  - Traverse rows, thrust within 10 %: D = +1.91 dB (52 levels).
  - 54 of 99 tapered levels are within ±3 dB.
  - By harmonic: +3.5, +3.4, +0.1, −1.0, −4.6 dB (flight +8.6 to +5.2).
- **What the numbers lean to, not established:** every check puts the code about 5 dB closer to the measured levels at rest than in flight. That points to the flight-only causes.
- **Two findings outside the question** went to ISSUE-049: the static thrust at part power, and the fall-off of the higher harmonics behind the disk.
- **Decided 2026-11-23 by Claude under the author's authority:** the ticket stays open. A next step would need data that the ground rows do not give: flight levels at a second distance, or a propeller in flight with its sections printed. No change was made to the code or to any case.
- The runner was run once, committed with this result, and then removed. The ground polars are kept: `data/report1377/polars_<set>_ground.json`.

**Closed 2026-11-23 (Claude, under the author's authority of that day, "keep going until the coverage map and issues are solved", and the rule of 2026-11-14, "if its not the exact data then just say inputs couldnt be found and move on").**
- **Searched:** TN 3417 (in `references/`) is the rectangular-blade forerunner, with the same boom at y = 0.655 D only. TN 4068 is superseded by Report 1377, which holds its data. Neither gives a second distance or printed sections.
- **One more reason no verdict is possible:** the printed power is a setting from the engine manufacturer's power curves (TN 3417 p. 4), not a measured shaft power, and no thrust instrument is listed. The blade angle of every row rests on that power.
- **Stated limit, unchanged:** for turboprops in flight, take the exterior field from measurement where the level matters (README, METHODOLOGY).
- **What the ground diagnostic adds, not established:** at rest, every check puts the code about 5 dB closer to the measured levels than in flight. That leans to the flight-only causes: forward speed, section Mach above about 0.7, and the outer unloading.

---

## ISSUE-047: the Report 996 section files differ from the published NACA 16-series sections

**Status:** closed 2026-11-22: measured, then re-run on the published sections at the author's decision of that day ("go for it", on the recommendation to re-run); no verdict changed (report `history/reports/issue047_r996_sections.md`). Recorded 2026-11-22 by Claude during Phase 156b (checking the section generator for `R1377_FLIGHT`). A decision for the author: a fix changes the polars of cases with a verdict after their results are known, so any re-run is post-hoc.

**What is wrong.** The ten contours in `data/report996/xfoil_sections/` came from the sibling repository's NACA 16 code (METHODOLOGY §polars). Measured from the files, with the published definitions (16-series thickness and the a = 1.0 mean line, reproduced to TR 824's printed 16-009 ordinates and a = 1.0 table):

| File | Max thickness (named) | Camber at mid-chord (published a = 1.0) |
|---|---|---|
| n16_101 | 0.0114 (0.01) | 0.0072 (0.0055) |
| n16_213 | 0.1335 (0.13) | 0.0117 (0.0110) |
| n16_312 | 0.1248 (0.12) | 0.0150 (0.0165) |
| n16_405 | 0.0507 (0.05) | 0.0205 (0.0221) |
| n16_410 | 0.1007 (0.10) | 0.0236 (0.0221) |
| n16_411 | 0.1083 (0.11) | 0.0211 (0.0221) |
| n16_506 | 0.0619 (0.06) | 0.0250 (0.0276) |
| n16_507 | 0.0741 (0.07) | 0.0276 (0.0276) |
| n16_508 | 0.0801 (0.08) | 0.0275 (0.0276) |
| n16_509 | 0.0935 (0.09) | 0.0255 (0.0276) |

Two files match; the others are off by 1–14 % in thickness and up to 30 % in camber, in both directions.

**Affected.** Every case on the Phase 69 polars of the Report 996 blade (`NACA996_THRUST_TORQUE_VS_MEAS`, `FIG12`, `FIG13A`, `FIG14`, the Report 996 polar display cases) and the N_crit fit to TN 1546 (16-312, 16-506, 16-509 are among the files that differ).

**Proposed action.** Regenerate the ten contours with the published definitions (the generator of Phase 156b), measure how much the polars and the Report 996 results move, and decide with the author whether the cases re-run (post-hoc label) or keep their record with this ticket as a stated limit.

**Measurement (fixed 2026-11-22, at the author's go-ahead of that day, before any run).** Diagnostic only: no verdict changes, no recorded result, polar file or section file in the repository is replaced, and the outputs stay in the scratch folder; the report keeps the numbers. Steps: (1) the ten contours from the published definitions (`xfoil_r1377.contour`, 161 points like the old files); (2) the Phase 69 grid and fill pass unchanged (N_crit 8; `xfoil_phase69.py` with only the section folder changed); (3) the TN 1546 N_crit runs (1–12) on the new 16-312, 16-506, 16-509 and the Phase 69b fit rule unchanged: does it still choose 8; (4) the Report 996 loads (`run_report996_loads.jl`), scaled acoustics (`run_report996_acoustics.jl`, scale factors from the new loads) and unscaled acoustics (`run_report996_unscaled.jl`) with only the polar file and the section folder changed, as four runs: old inputs (must reproduce the recorded CSVs), new section areas only, new polars only, both; (5) the other cases on this polar file (`TN1546_SECTION_POLARS_VS_MEAS`, `PROP_BB_FIG14`, `PROP_BB_FIG17`, `T2_PRED_BB`) on the new polars. Reported: the change of c_l and c_d at matched points, of C_T and C_P (%), and of every compared sound level (dB), with the count of each case's own criterion on the new inputs as information. 16-507 and 16-508 already match the published shape, so their polar change measures what a new contour of the same shape changes by itself. What the numbers mean for the records is the author's decision; this measurement fixes no threshold.

**Result (2026-11-22; `history/reports/issue047_r996_sections.md`; sections, polars and fit table first kept in a folder used by no case; after the re-run below they are `data/report996/xfoil_sections`, `polars_phase69_ncrit8.json` and `data/polars/issue047_ncrit_fit.md`).** The run on the old inputs reproduces the three recorded CSVs exactly. Deviation from the plan, decided 2026-11-22 by Claude: the sections, polars and fit table were kept in the repository after all, labelled "used by no case", so that a re-run would not need the 4.5 hours of XFOIL again. Nothing a case reads was changed.
- **Correction to the plan above:** 16-507 and 16-508 are not a control. The old 16-507 is 7.4 % thick, and the old 16-508 closes the trailing edge where the published form is open by 0.16 % of the chord. Their c_l changes (median +0.04) are real shape differences, so all ten files differ from the published shapes, not eight ("Two files match" above holds only for thickness and camber).
- **Section data:** median c_l change −0.02 to +0.07 by section; c_d +2 to +6 %.
- **N_crit fit:** still 8. Held-out 16-312 at 19/26, still not met.
- **Thickness area alone:** at most 0.16 dB.
- **With the new polars:**
  - Scaled levels move by a median 0.05 dB, but up to 3.2 dB at tip Mach 0.9 (9 of 78 levels over 1 dB, all at tip Mach 0.9).
  - Unscaled levels move up to 5.2 dB.
  - C_P rises 50–73 % at tip Mach 0.9, and 0–14 % elsewhere.
- **Counts on the new sections** (information, post-hoc): NACA996_THRUST_TORQUE_VS_MEAS 27/32, FIG14 22/24, FIG12 31/40, FIG13A 14/14, TN1546_SECTION_POLARS_VS_MEAS 20/27, broadband cases unchanged. No verdict would change.
- **Decision (author, 2026-11-22): re-run.** Done the same day. `data/report996/xfoil_sections` and `polars_phase69_ncrit8.json` now hold the published sections and their polars. The old ones are `xfoil_sections_pre047` and `polars_phase69_ncrit8_pre047.json`, and the old results `scale_factors_pre047.csv`, `f1a_results_pre047.csv`, `f1a_results_unscaled_pre047.csv`. The scripts that made the pre-Phase-69 record point at the old sections.
  - Re-run cases (post-hoc labels in CASE_RECORDS): NACA996_THRUST_TORQUE_VS_MEAS 27/32, not met; NACA996_FIG14_HARMONICS_VS_MEAS 22/24, met; NACA996_FIG12_HARMONICS_VS_MEAS 31/40, met; NACA996_FIG13A_H1_VS_MEAS 14/14, met; NACA996_P12_PHASE_VS_MEAS 42.5°, no verdict; TN1546_SECTION_POLARS_VS_MEAS 20/27, information; NACA996_FIG6_RMS_VS_MEAS, NACA996_FIG7_LOADING_TREND_VS_MEAS, NACA996_SECTION_POLARS_DISPLAY replayed.
  - Two unit tests pinned Fig. 14 at 24; they now pin 22, with the reason.

---

## ISSUE-046: no forward-flight propeller case at turboprop size and tip Mach with the blade printed

**Status:** closed 2026-11-22 (Phase 156): NACA Report 1377 compared once; no verdict by the input rule fixed beforehand, so not registered; the limit is stated in README and METHODOLOGY; the level difference is ISSUE-048. Recorded 2026-11-14 by Claude, at the author's request of 2026-11-14 ("do another scan of the validation coverage and check whats needed so i can prove that the tool is viable for turboprops"). Report: `history/reports/turboprop_viability_scan.md`.

**What is missing.** The propeller half of the chain is validated only statically on a 1.2 m two-blade propeller (Report 996, near field on scaled loads; loads not met) and at low speed on a 0.3 m propeller (Pereira). Report 1012's forward-flight loads carry no verdict (ISSUE-042, 043). No in-flight fuselage pressure with a printed blade is held: the Commander 695A (CR-178004) and the OV-10A (TM-102285) lack it as far as known.

**156a, the data search (done 2026-11-15).**

| Source | What it holds | Usable? |
|---|---|---|
| NACA Report 1377 (Kurbjun, Vogeley 1958; NTRS 19930092360), with NACA TN 3417 (NTRS 19930084203) and TN 4068 (NTRS 19930084988), which it supersedes | Flight tests on a single-engine fighter: two four-blade propellers of 3.40 m (11 ft 2 in), one with rectangular blades (Hamilton Standard 6547A-6, TN 3417) and one with tapered blades. Sound-pressure levels of the blade-passage harmonics at a boom microphone 0.655 D from the axis, at three axial positions, flight Mach 0.22 to 0.72, printed in Tables I and II with power, engine speed, airspeed, static pressure and temperature. Blade width, thickness, angle and design lift coefficient against radius in Fig. 2 | **Yes, with two inputs not printed** (below): turboprop size, forward flight, helical tip Mach 0.74 to 1.05 |
| NASA TM-102285 (OV-10A; NTRS 19890016304) | Fuselage-surface tones in flight on two microphone arrays | No: the Hamilton Standard 1027A-0 blade is named, its geometry is not printed |
| NASA CR-178004 (Commander 695A) | Exterior and cabin tones in flight | No: the blade is not printed (AC_C695A cases, no verdict) |

**156b, the case `R1377_FLIGHT`: decisions and criterion (fixed 2026-11-15 by Claude, under the author's authority of 2026-11-15 ("you have full control ... do not ask for permission from me to do anything"), before any load or sound level is computed).**

- **Compared.** The rms sound-pressure level of blade-passage harmonics 1 to 5 at the boom microphone (dB re 20 μPa), this code against Report 1377 Tables I and II, both propellers. Chain span Blade loads → Free field; compared with measurement.
- **Rows, chosen from printed quantities alone.** Flight rows only (the static rows are not the gap). Helical tip Mach number as printed ≤ 0.90, the top of the polar Mach grid. Printed power ≥ 500 hp (the report's "approximately 0" power is not a defined load). Every printed level of harmonics 1–5 on those rows.
- **Tolerance and pass rule.** ±3 dB per level; met if at least 75 % of the levels are within it, over both propellers together. Why ±3 dB: the report's repeated runs differ by up to 1.5 dB and its system response is flat within ±1 dB, so ±2 dB (Report 996's static tolerance) would not be clearly above the data's own scatter.
- **Inputs as printed.** Diameter 3.404 m; four blades; propeller speed 0.479 × engine speed; airspeed, static pressure and temperature per row; microphone at 0.655 D from the axis and x = −0.125 D, 0, +0.125 D; blade width, thickness, blade angle and design lift coefficient from Fig. 2, digitized by script.
- **Blade angle setting.** The propellers are constant-speed and the setting is not printed. It is set, per row, so that the computed shaft power equals the printed power (as in the 695A cases). The sound levels are what is compared; the power is not.
- **Two inputs the report does not print, each with its rule.** (1) *The airfoil family.* Taken as NACA 16-series with the a = 1.0 mean line at the printed design lift coefficient (the family whose blades NACA describes by these same four curves in Reports 996 and 1012). Check: the same run on NACA four-digit sections of the same thickness and design lift (camber line maximum at mid-chord). (2) *The power's accuracy.* It comes from manifold pressure and engine speed ("approximately 1,000 horsepower"). Check: the same run at ±5 % power. **If either check moves any compared level by more than 1 dB (a third of the tolerance), the case carries no verdict** (input rule; ISSUE-037, ISSUE-042).
- **Polars.** XFOIL by the Phase 69 procedure, unchanged (free transition, N_crit 8, 240 panels, Viterna extension), on sections at the blade's own thickness and design lift; Reynolds grid extended to the blade's range. No polar setting is chosen from this case's results.
- **Blade root.** The innermost radius Fig. 2 prints for the blade width. The dashed inboard parts of the curves are used as printed.
- **Not modelled, stated as limits.** The airplane (nose, wing and fuselage near the microphone, which the report treats as free space); the engine exhaust; any blade deflection.
- **One run.** The result is recorded whatever it is; nothing is changed after it.

**156b, inputs read and the rules they needed (decided 2026-11-22 by Claude, under the author's authority of 2026-11-15 and the go-ahead of 2026-11-22 ("Yes, continue 156b"), before any polar, load or sound level is computed).**

- **Tables I and II** are in `data/report1377/tables_I_II_flight.csv`: 47 tapered and 24 rectangular flight rows, harmonics 1–5, read in two passes with no disagreement (`data/digitizers/r1377_tables/`). Checked against the table's own arithmetic (BPF, M∞ = V/a, M_R, M_t): four rows disagree with themselves in the print, kept as printed. The row rule takes the printed M_t, so tapered row 9 (printed 0.89, 0.92 from its own V, t and N) is in, and tapered row 38 (printed 0.92, 0.885) and rectangular row 6 (printed 0.92, 0.896) are out. **The rows: 28 tapered and 11 rectangular, 179 levels.**
- **Blade root (the rule above, made exact).** A section needs its width, angle and thickness, so the root is the innermost radius at which Fig. 2 prints all three: tapered r/R 0.349 (the width curve ends there), rectangular 0.271 (the blade-angle curve ends there; the width curve runs on to 0.165). Read by script (`qa/fig2_pixels.json`, `inner_ends`). Blade stations are the digitized ones from the first inside the root: tapered 0.40–0.95, rectangular 0.30–0.95, every 0.05.
- **Blade tip.** Fig. 2's curves end at about r/R 0.96; the last station is 0.95, the tip radius is D/2, and the load falls to zero there through CCBlade's tip loss (as in every case of this code).
- **A third input the report does not print: the rectangular blade's design lift inboard of r/R 0.60.** Its curve meets the top border (0.50) at about 0.55–0.60 with a level tangent, in Report 1377 and in TN 3417 alike. Taken as 0.50 inboard. Check: the printed slope between 0.60 and 0.70 carried inboard (0.60 at r/R 0.30). Same 1 dB rule as the two above.
- **Sections.** NACA 16-series thickness and the a = 1.0 mean line by their published definitions (TR 824's 16-009 ordinates and a = 1.0 table are reproduced to the printed digits). The four-digit check uses the four-digit thickness (open trailing edge) and the parabolic camber line with its maximum at mid-chord, camber = design lift / 4π (thin-airfoil ideal lift of that line). Polar sections at r/R 0.40 (tapered) or 0.30 (rectangular), then 0.40 … 0.90 and 0.95, each at that station's own thickness and design lift; the stations between take the blend by thickness that the polar loader already applies (the thickness falls monotonically on both blades).
- **Polar grid.** Phase 69 settings unchanged (XFOIL 6.99, free transition, N_crit 8, 240 panels, α −6° to 20° by 0.5°, Viterna past the converged span with each blade's own c/R at 0.75 R). Reynolds 7·10⁵, 10⁶, 1.5·10⁶, 2·10⁶, 3·10⁶, 4·10⁶ and Mach 0.2 … 0.9: each section is run only on the grid points that bracket the range it meets on the 39 rows, from the printed speed, rpm, pressure and temperature without induction (Re 0.7–3.1·10⁶, M 0.30–0.89).
- **Air and observer.** Density, speed of sound and viscosity (Sutherland) from the printed static pressure and temperature; V is the true airspeed (M∞ = V/a holds on every row). The microphone is at 0.655 D from the axis and x as printed (positive ahead), moving with the airplane at V. Shaft power = the printed engine power. Level = 20 log₁₀(p_rms / 20 μPa) of each harmonic.
- **The checks are three** (airfoil family, power ±5 %, inboard design lift); if any moves any compared level by more than 1 dB, the case carries no verdict.
- **Found while checking the generator (not this case):** `data/report996/xfoil_sections/n16_509.dat` is 9.35 % thick with about 7.5 % less camber than the published 16-509. Ticket ISSUE-047; the Report 996 cases are not touched here.

**What it needs.** A data search first (TM-102285 and its companions; analyses of the 695A flights; any NASA forward-flight propeller test of 2.5–4 m with the blade printed). If nothing prints the blade, the limit is stated in the record and the tool's guidance: for turboprops, take the exterior field from measurement or a separately validated propeller code.


**Search, 2026-11-23 (Claude, under the author's authority of that day: "keep going until the coverage map and issues are solved", then "why stop when you can search").** It looked for the inputs that keep cases without a verdict, and for turboprop flight data with the blade printed. Nothing was found that would change a verdict.

| Source | What it holds | Why it is not the input |
|---|---|---|
| NASA CR-178389 (Wilby, Wilby, 1988; scan, read as page images) | A second analysis of the Commander 695A flights. Dowty Rotol three-blade propeller with supercritical sections, 2.69 m. Skin 1.6 mm; "longitudinal stiffeners consist mainly of longerons at three vertical stations" (p. 3) | No blade geometry. Its predictions (p. 22) use the SAE AIR-1407 method, which needs only diameter, blade count, tip Mach and power, and the power was estimated |
| NASA TM-85722 (in `references/`; moved from `Cabin_Noise/references/` 2026-11-30) | The same 695A: rectangular cross-section, cabin height 4.76 ft, length 17.5 ft, skin 0.064 in, stiffener depth 2 in, frame doublers near the propeller plane | No cabin width, no stiffener section properties, no blade |
| SAE 830733, *Acoustic evaluation of three turbo propellers* (a Commander 695, near and far field) | Abstract only | Behind a paywall. Whether it prints a blade is not known |
| NASA TM-102285 (OV-10A, scan, read as page images) | Hamilton Standard 1027A-0, three blades, 2.59 m. 12 fuselage microphones at about 1.75 m from the axis (Table I). Engine torque and rpm recorded; blade angle filmed | No blade geometry. Levels are plotted only, not tabulated |
| NACA TN 4068 | — | Superseded by Report 1377 (same data) |
| NACA TN 3424 (6 %-thick sections, including 16-006) | Section data from Mach 0.3 | Still 6 % thick, the limit TN 1546 already has; NACA996_THRUST_TORQUE_VS_MEAS needs thinner sections (Phase 152) |
| Hartzell Manual 114-8 (in `references/`) | 9333C blade width and thickness by station (already used) | No twist, no section |

**Decision 2026-11-23 (Claude, under the same authority).** For the eleven cases without a verdict for want of inputs, the inputs could not be found:
- the 695A and Aero Commander blades;
- the 695A cabin width and stiffener sections;
- TP-2444's lining as run;
- the Phase III trim's facing side;
- NASA's unprinted routines.

They stay as they are. The partial 695A structure above (skin, height, stiffener depth) is not enough for the cabin model, which needs the stiffener section properties. Nothing was downloaded into the repository: the two scans were read from the fetched copies.

**SAE 830733, 2026-11-23.** The author's first answer was "Leave it" (not bought or requested by Claude). The author then said "i can get it myself bring it as an issue": ISSUE-050, closed 2026-11-24 because the author could not get it. The author found a copy on 2026-11-30; it was read and holds none of the missing inputs (ISSUE-050).

---

## ISSUE-045: the Merlin IVC's measured cabin levels in flight are not compared with this code

**Status:** closed 2026-11-15 by Phase 155 (`history/reports/phase155_merlin_flight.md`). H1 and H5 of run 10 are transcribed and checked against the print's own lower quarter and the deck cards. The upsweep side is the full mirror of the field; checked against Table 23, it follows PAIN's printed change within 0.4 dB. New case **CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN met 15/15** (12 rows held out; the code is 0.9–2.8 dB below PAIN). Against the measured levels, information only: code − measured −1.0, +3.5, +0.2, +8.4, −1.3 dB, where PAIN had +1.7, +5.9, +1.9, +9.5, +1.0 dB. CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN's stale note is corrected. Was: open, Phase 155. Recorded 2026-11-14 by Claude, at the author's request of 2026-11-14 ("do another scan of the validation coverage and check whats needed so i can prove that the tool is viable for turboprops"). Report: `history/reports/turboprop_viability_scan.md`.

**What is missing.** CR-172428 §5.4 compares PAIN with the measured space-average cabin levels of a turboprop in flight (Merlin IVC, runs 10–12, Table 23; NASA's statistics in Table 24). This code reproduces PAIN's run 10 (CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN, a diagnostic, H2–H4; 1.3–2.4 dB below PAIN since ISSUE-032) but has never been set against the measurement. That would be the record's only turboprop cabin case against measurement.

**What stands in the way.**
1. The measured level is the power sum of both propellers (downsweep and upsweep, p. 164). This code has no blade-sweep switch; App. A p. 189 prints the program change by which PAIN builds the upsweep field from the downsweep input.
2. Run 10's H1 and H5 field pages have phase rows cut in the scan; whether only PAIN's generated mirror rows (L = 1–9) are cut is not yet checked.
3. Runs 11 and 12 are not printed.

**Decisions and criteria (fixed 2026-11-15 by Claude, under the author's go-ahead of 2026-11-15 ("Yes, start 155") and the standing rules, before any H1 or H5 run, any upsweep run and any comparison of this code with the measured flight levels).**

1. **H1 and H5 fields (155a).** Every input row (L = 10–19) of both pages is printed; only rows PAIN generates are cut (H1 phase L = 1; H5 phase L = 1–2). The lower-quarter phase rule is App. A item 5's `DELPH = 2·B·IH·ALPHAL(L)`, with ALPHAL the angle at the propeller hub between the propeller line and the grid line. On the fully printed H2–H4 it reproduces every printed lower phase to 0.1° at all 16 stations. The cut rows are generated by that rule; every other cell is transcribed. Each transcribed value is checked against its printed mirror: amplitude exactly, phase by the rule within 0.3°.
2. **Upsweep (155b).** App. A item 5 swaps `PMH(K, L+9)` and `PMH(K, 11−L)` when the blade-sweep card is −1. On the printed field the amplitudes are already mirror-symmetric, so a magnitude-only swap would change nothing. Table 23 prints different downsweep and upsweep levels, so the swapped array carries the phase too. The upsweep field is taken as the full mirror (value at L moved to 20 − L); the in-flight level is the power sum (p. 164).
3. **New case CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN (P).** Run 10 from PAIN's printed deck and field against PAIN's printed space-average levels. Downsweep H1–H5 from App. D (the printed totals 99.90, 96.59, 88.06, 83.92, 71.02 dB); upsweep and both sides H1–H5 from Table 23. Tolerance ±3 dB per row (Phase 101b's, fixed 2026-10-30); met if at least 4 of 5 rows are within it in each of the three forms. Labels: downsweep H2–H4 are post-hoc (seen since Phase 102); every other row is held out. CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN stays the diagnostic of the trim-per-band question; its stale note "CR172428_MERLIN_STRUCT_MODES_VS_PAIN not met" is corrected.
4. **Against the measured flight levels (155d): no verdict, no case.** The measured run 10 space averages carry wide confidence limits. CR-172428 says 4 of 5 predictions fall inside the 95 % limits, and Table 23 puts H2's prediction 5.9 dB above the measured mean. So H2's 95 % limit lies at least 5.9 dB above the mean, more than the ±4 dB tolerance used for cabin tones (CR172428_LEVELS_VS_MEAS). The rule of 2026-11-10 asks for data whose scatter is clearly smaller than the tolerance, so this comparison cannot carry a verdict at ±4 dB. A wider tolerance would not discriminate. It is run once and reported as information (code, PAIN, measured, NASA's 95 % and 99 % limits), with no case registered.

**Also.** CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN's record says "no verdict (CR172428_MERLIN_STRUCT_MODES_VS_PAIN not met)"; CR172428_MERLIN_STRUCT_MODES_VS_PAIN is met since Phase 142.

---

## ISSUE-044: the Report 996 blade input differs from the NACA blade-form figures near the root and the tip

**Status:** closed 2026-11-14 by Phase 154 (`history/reports/phase154_r996_blade_angle.md`): the Report 996 cases run on Report 996 Fig. 3(c)'s blade angle; NACA996_THRUST_TORQUE_VS_MEAS stays not met 24/32, FIG12, FIG13A and FIG14 stay met, all post-hoc. Decided 2026-11-14 (Claude, under the author's authority of 2026-11-14 ("do thats right")): Phase 154 takes the blade angle from Report 996 Fig. 3(c) and keeps the root at r/R 0.271; re-runs are post-hoc. Was: open, not assigned to a phase. Recorded 2026-11-14 by Claude from ISSUE-043. A decision for the author: it would change the inputs of cases with a verdict after the results below were seen, so any re-run is post-hoc.

**What differs.** The Report 996 cases build the blade from `blade_form.csv` (CR-196702 App. B-1, a 1996 tabulation of the NACA blade-form curves) from r/R 0.271, with a spinner radius of 0.1651 m that `propeller.yaml` calls an approximation.
- Report 1012 Fig. 2 and Report 996 Fig. 3(c) both draw the blade angle straight to the tip. By script on Report 1012 Fig. 2, the table has more pitch beyond r/R 0.9: +0.44° at 0.95 R and +0.84° at the tip, relative to 0.75 R. Elsewhere the two agree within 0.25°.
- Report 1012 Fig. 2 marks the spinner of the forward-flight tests at r/R 0.331. The static tests' spinner is not printed in the documents in `references/` (Report 996 Fig. 4 shows a small hub).

**What it would move (diagnostic runs of 2026-11-14, `issue043_cause.md`).** Report 1012 forward flight: most of the displacement of ISSUE-043. Static Report 996 loads at 10°: C_T from −2.4 % to −6.1 % with both inputs, still inside ±15 %; at 20° from −30.4 % to −32.0 %. The acoustic cases run on loads scaled to the measured thrust and torque, so they would move only through the load distribution (not run).

**What a decision needs.** (1) Whether the tip twist follows the NACA figures (the primary source) or the table; (2) which root radius the static tests had. RM L8H25a (not in `references/`) may print the static rig. (3) Whether any case is re-run on the result, with its post-hoc label.

---

## ISSUE-043: forward-flight loads lie about 3 % higher in advance ratio than NACA Report 1012's

**Status:** closed 2026-11-14 (Claude, at the author's request of 2026-11-14 ("Yes, look for it"); report `history/reports/issue043_cause.md`). **Most of the displacement comes from two inputs in which the code's blade differs from the blade Report 1012 prints in its Fig. 2, not from the loads model.** (1) The code integrates the blade from r/R 0.271; Fig. 2 marks the spinner at r/R 0.331. (2) Beyond r/R 0.9 Fig. 2 has less pitch than the CR-196702 table (−0.44° at 0.95 R, −0.84° at the tip, relative to 0.75 R). With both as Fig. 2 prints them, the shift in J falls from 3.6 % to 1.0 % on the loaded side and from 3.1 % to 1.4 % on the falling side. It no longer grows with blade angle, and C_T is +4.4 % (loaded) and +11.1 % (falling) at the median. Unexplained: a uniform 1–1.5 % shift (about 0.3°) and an efficiency about 0.01–0.015 low. Nothing was changed or adopted. Whether the Report 996 cases should take these inputs is ISSUE-044. Was: open, not assigned to a phase. Recorded 2026-11-14 by Claude from Phase 153. No verdict, criterion or code changes. **The diagnostic's answer (2026-11-14, `history/reports/issue043_loaded_side.md`): present on the loaded side too.** On 23 loaded-side points C_T is a median 11.1 % high and C_P 14.6 %. The advance-ratio displacement is the same as on the falling part (3.6 % against 3.1 %), and the air state does not explain it there (Reynolds ±20 % moves values by under 2.5 % at 21 of 23 points). What is still open is the cause.

**What was seen.** On 38 points of Report 1012 Fig. 5 (Mach 0.165–0.675, blade angles 30°–60°), this code's C_T and C_P are both high at every point, and the efficiency stays close (median 0.897 against 0.913). The code gives the measured C_T at an advance ratio 0.5 % to 4.9 % higher (median 3.1 %), roughly one degree of blade angle. On the falling part of the curves that is +7 % to +83 % in C_T.

**Why it has no verdict.** All 38 points lie on the falling, lightly loaded part of the curves, the only part the digitizer could read. There the unprinted tunnel air state moves the result by up to 24 % through the Reynolds number.

**What is not known.** The cause. Candidates, none tested: the reference line of the printed blade angle; blade twist under load; the zero-lift angle of the XFOIL polars; the tunnel Mach correction. Whether the same shift is present where the tool is used (Pereira's loads are within 1 % of the measured thrust at one condition, `PEREIRA_THRUST_TORQUE_VS_MEAS`).

**The diagnostic (fixed 2026-11-14 by Claude at the author's request "can you read it", before any point of the loaded part was read or any load computed there).**

- **Question.** On the loaded side of the curves, is the code high by a similar amount, or is the difference confined to the falling part near zero thrust?
- **Points.** The gridline points that ISSUE-042's committed point rule selects (efficiency ≥ 0.70, helical tip Mach ≤ 0.90, blade angles 30°–60°) and that are not among the 38 already read.
- **Reading.** The script locates every value in the pixels. The eye only accepts or rejects a point's curve identity on the overlay, recorded in the script (as for Report 996's symbol identities, `data/report996/naca_4-5-08-03/measured/NOTES.md`). Each point also passes the efficiency check (J·C_T/C_P within 0.015 of the drawn efficiency curve) and the second pass (within 2 %).
- **How the answer is decided.** From the median relative difference of C_T and of C_P over the new points: both within ±7.5 % (half the tolerance) → *confined to the falling part*; both above +7.5 % → *present on the loaded side too*; anything else → *mixed*. Also reported: the efficiency difference, the Reynolds ±20 % sensitivity at each point, and the advance-ratio shift where it is well defined (|d ln C_T / d ln J| ≥ 1 on the code's curve).
- **No verdict, no case.** The falling-part result is known, and the comparison as committed already failed its input check. A verdict on a subset chosen now would be post-hoc. The result goes in a report; the runner is not kept.

**Read 2026-11-14, before any load was computed at these points.** 23 points on the loaded part: panels (a)–(d), Mach 0.165–0.43, blade angles 40°–60° (`naca_report1012_fig5_ct_cp_loaded.csv`). Panels (e)–(j) gave no point that passes the checks, and nothing at 30° or 35° survived. Of 52 candidates, 24 fail the efficiency check or the second pass; of the other 28, four are rejected by eye for curve identity (each with its reason in `run_loaded.py`) and one because its curve ends at the gridline. Caution: on the loaded side every efficiency curve lies near 0.9, so the efficiency check confirms the reading but not the blade angle; identity rests on the eye check of the overlays.

**What it needs.** The loaded part of Fig. 5 (advance ratios below best efficiency) read by hand, which `IMPLEMENTATION_PLAN.md` §2.2 allows for a pass by the author; then a comparison with its criterion fixed first. Choosing a blade-angle offset from this result would be tuning.

---

## ISSUE-042: forward-flight thrust and power of the Report 996 blade, a second test of the blade loads

**Status:** closed 2026-11-14 (Claude, under the author's authority of 2026-11-14; Phase 153, report `history/reports/phase153_forward_flight_loads.md`). One run: C_T 5/38 and C_P 5/38 within ±15 %, the code high at every point (+6.5 % to +83 %). A ±20 % change of the Reynolds number moves a compared value by up to 24.1 % (limit fixed beforehand: 5 %), so the comparison carries **no verdict** and is **not registered as a case**; its runner was removed, the data and the digitizer are kept. What it shows is ISSUE-043. Recorded 2026-11-14 by Claude (found while searching for ISSUE-030's data).

**What is missing.** The blade loads are tested against measurement once, statically (`NACA996_THRUST_TORQUE_VS_MEAS`, not met 24/32). In forward flight, where the tool is used, the loads are shown at Pereira's one condition without a criterion (`PEREIRA_THRUST_TORQUE_VS_MEAS`).

**What was found.** NACA Report 1012 (Delano 1951, NTRS 19930092067) Fig. 5: C_T, C_P and efficiency of the NACA 4-(5)(08)-03 two-blade propeller against advance ratio, blade angles 20° to 60° at 0.75 R, forward Mach numbers 0.165 to 0.725. The blade is the one already in `data/report996/`. NACA RM L9G06a (NTRS 19930085929) extends it to Mach 0.925.

**Criterion (fixed 2026-11-14 by Claude under the author's authority of that day, before any value was read from the figure and before any load was computed).**

- **Case:** `R1012_LOADS`. **Compared:** C_T and C_P of this code against the measured curves of NACA Report 1012 Fig. 5 (the NACA 4-(5)(08)-03 two-blade propeller).
- **Tolerance and pass rule:** those of `NACA996_THRUST_TORQUE_VS_MEAS`, unchanged: |computed / measured − 1| ≤ 0.15, and the case is met only if every row is within it.
- **Panels:** every panel of Fig. 5 (tunnel Mach 0.165 to 0.725), every blade angle the panel prints.
- **Points, chosen from the measurement alone:** on each blade-angle curve, the advance ratios on the figure's labelled grid (J = 0.2, 0.4, 0.6, …) at which (i) the measured efficiency read on the same gridline is at least 0.70, and (ii) the helical tip Mach number M √(1 + (π/J)²), from the printed M and J, is at most 0.90, the top of the polar set's Mach grid. Each point gives two rows, C_T and C_P.
- **Inputs:** blade form `data/report996/naca_4-5-08-03/blade_form.csv` set to the printed blade angle at 0.75 R; two blades; D = 1.2192 m; polar set `polars_phase69_ncrit8.json`, primary, as `NACA996_THRUST_TORQUE_VS_MEAS` uses it; the code as shipped, no load scaling.
- **Two inputs the report does not print, fixed here:** (a) the free-stream Mach number is taken as the tunnel-datum Mach number (the report's Fig. 4 puts the difference at 2 % or less; J is already corrected); (b) the air state is standard sea-level stagnation (288.15 K, 101 325 Pa; the tunnel is atmospheric), which enters only through the Reynolds number. One extra run with the Reynolds number changed by ±20 % is reported; if it moves any compared value by more than a third of the tolerance (5 %), the case carries no verdict (input rule).
- **Reading error:** each value is located by script on a 300 dpi render calibrated on labelled gridlines, read a second time by a different method, and must agree within 2 % of the value; a point that does not is re-read, and dropped with a note if it still does not.
- **One run.** The result is recorded whatever it is. No polar, option or point is changed after it.

**Digitized 2026-11-14 (153c), before any load was computed.** 38 points: Mach 0.165–0.675, blade angles 30°–60° (`data/report996/naca_4-5-08-03/measured/wind_tunnel/`). Three things differ from the wording above, each decided from the figure alone:

1. *Second reading.* Pass B uses its own calibration (the grid lines next to the point) and its own estimator (a line fit on the raw ink); it starts from pass A's position, so it is not blind. The independent check is the report's own efficiency curve: J·C_T/C_P must agree with it within 0.015.
2. *Points dropped as unreadable.* Blade angles 20° and 25°, and the shallow part of every curve at low advance ratio: the script cannot tell the crossing curves apart there with certainty. The kept points therefore lie at and above the advance ratio of best efficiency, the lightly loaded side.
3. *Efficiency in the point rule* is J·C_T/C_P from the two read values.

**Cautions.** The sibling repository's k_cl and k_cd were fitted to RM L9G06a; they are not used here and stay unused. The criterion, the points and the Mach numbers are fixed and dated before any load is computed. It does not fix `NACA996_THRUST_TORQUE_VS_MEAS`.

---

## ISSUE-030: NACA996_THRUST_TORQUE_VS_MEAS (24/32) misses because XFOIL's section drag is low; the fix needs more measured section data or CFD

**Status:** closed 2026-11-14 (Claude, under the author's authority of 2026-11-14 ("if its not the exact data then just say inputs couldnt be found and move on")): **the inputs could not be found.** Searched: TN 1546 (nothing under 6 % thick or below Mach 0.3), TN 976, Korkan's data bank (a fit, not measurements), RM L9G06a and Report 1012 (propeller loads, not section data); no CFD polars are published. `NACA996_THRUST_TORQUE_VS_MEAS` stays not met 24/32 with its recorded cause. Report: `history/reports/phase152_coverage_scan.md`. The forward-flight loads are a new test, ISSUE-042. Was: on hold, not assigned to a phase (author 2026-11-10: "hold off on creating a phase plan as this requires further cfd/digitization"). Recorded 2026-11-10. No criterion, tolerance or verdict changes.

**What is wrong.** `NACA996_THRUST_TORQUE_VS_MEAS` is not met: 24/32 within ±15 % (thrust 11/14, power 13/18), worst 39 %. Section lift is not the cause: a lift shift of the size measured moves thrust by at most 7.9 % (Phase 73). XFOIL's drag is about 25 % below NACA TN 1546's measured drag and accounts for about half the torque gap (ISSUE-027). It is the only not-met case on the chart that traces to the polars.

**What was tried.** Coverage of the blade by TN 1546's measured sections (Phase 141d, `history/reports/phase141d_tn1546_coverage.md`): 0.30, 0.53, 0.67 and 0.72–0.76 of the span at tip Mach 0.45, 0.60, 0.75 and 0.90. The three digitized sections have design lift 0.3 and 0.5 only; the blade's inner and tip sections run 0.13–0.3.

**What it needs before a phase can be planned.**
1. Digitizing TN 1546 Figs. 3(b), 3(c), 3(d), 3(f) and 3(g) (design lift 0.1 and 0.2, 6–15 % thick) by the procedure of `IMPLEMENTATION_PLAN.md` §2.2; or
2. Section polars from a CFD solver of higher fidelity than XFOIL, with every setting fixed and dated before any load is computed;
3. Optionally NACA RM L9G06a (D-26, not in the repository): forward-flight thrust and power of the same blade, a loads check no polar set was built from.

**Cautions.** NACA996_THRUST_TORQUE_VS_MEAS's history is already post-hoc; whether a re-run on new polars carries the verdict is decided and dated before it is run. A CFD or interpolation setting chosen by its effect on the loads would be calibration (CLAUDE.md). Phase 141e (measured-polar set) waits on this issue.

**Not done yet.** Nothing has been digitized or run.

---

## ISSUE-029: Which of the 43 chart cases are worth keeping, and a rule before any new case is added

**Status:** closed 2026-11-11 by Phase 150 (`COMPLETED_PHASES.md` §8cn; `phase150_layout_and_cases.md`): 48 cases retired as listed; the move of the 44 test-only cases off the GUI list is ISSUE-040. Recorded 2026-11-09. Raised by the author ("i created many validation cases that arent met and arent useful im not even sure if i should be keeping those cases"). The sorting below was approved by the author on 2026-11-09 ("Yes, use it"). It comes from the case records; nothing has been moved yet. Solution: Phase 135f, then the phase that owns each case.

**Summary.** Sorted by the chart rule decided on 2026-11-09 (runs the shipped code; every input printed or measured; compared with a measurement or with NASA's program output), 18 of the 43 cases weigh on the tool's validity, 2 more are sums that belong inside one of them, 5 need one fact checked, and 18 do not. Of the 27 not-met rows, 7 stay on the chart. So most of the red on the chart today is not about the tool.

**Sorting (approved 2026-11-09; from the case texts, so each row is still checked against the code in Phase 135f, and a row the code contradicts goes back to the author).**

| Case | Now | Proposal | Why |
|---|---|---|---|
| NACA996_THRUST_TORQUE_VS_MEAS | not met 24/32 | Keep | the only test of the blade loads against measurement |
| NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG13A_H1_VS_MEAS, NACA996_FIG14_HARMONICS_VS_MEAS | met | Keep | the sound model given the measured loads; each needs its independence record (ISSUE-021) |
| PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS | met 3/3 | Keep | the only forward-flight waveform timing |
| PEREIRA_FIG8_DIRECTIVITY_VS_MEAS | not met 10/14 | Keep | forward-flight levels at seven angles |
| PEREIRA_FIG9_HARMONICS_VS_MEAS | not met 15/18 | Check | Phase 74 found it equal to Fig. 8 within 0.1 dB at the shared angles; probably a duplicate |
| TN1546_SECTION_POLARS_VS_MEAS | not met 13/26 | Diagnostic | tests the section data fed to the Report 996 cases: an input, not the tool |
| NACA996_P12_PHASE_VS_MEAS | not met 0/1 | Diagnostic | one value; the report does not state the two stations it was measured between, and its own theory misses it by 10° |
| NACA996_FIG10_BLOCKING_FLAT_VS_MEAS | met 5/5 | Check (Phase 144) | runs the R1 blocking; the tool's default is R2, whose result on the same data is on record (about 2 dB under) |
| CR3813_FIGE12_BLOCKED_SPL_VS_PAIN | not met 29/31 | Diagnostic | runs R1 against a hand-read curve whose reading spread (2.91 dB) is nearly the tolerance (3.41 dB) |
| CR172428_P68_BLOCKING_VS_PRINTED | met 6/6 | Unit check (decided) | the equation written out |
| CR172428_LEVELS_VS_MEAS | not met 5/9 | Keep | the main cabin case against measurement; its misses are H1 at 3000 and 5000 rpm, where NASA's PAIN misses by the same amount |
| CR172428_DB_VS_MEAS, CR172428_DBA_VS_MEAS | not met 1/3 | Keep inside CR172428_LEVELS_VS_MEAS | the dB and dB(A) sums the author asked for; rows of the parent, not bars of their own |
| CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN | met 9/9 | Keep | the held-out proof that the shipped form reproduces PAIN |
| CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS | met | Check | the same measurement and field as CR172428_LEVELS_VS_MEAS's 4000 rpm points, with CR-3813's cabin inputs; one tone passes only through the gate that compares with NASA's prediction |
| CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS | met | Diagnostic | puts measured damping in place of the tool's damping model |
| CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN, CR172428_DB_PRINTED_FORM_VS_PAIN, CR172428_DBA_PRINTED_FORM_VS_PAIN | not met | Diagnostic (decided) | old program form |
| TP1964_NR_CHANGEOVER_VS_MEAS | not met 9/18 | Keep | the shipped path on an independent measured cylinder |
| TP1964_NR_VS_MEAS | not met 6/18 | Diagnostic | the same cylinder without the changeover, which is not how the tool runs |
| TP1964_NR_VS_NASA_PRED | not met 6/18 | Diagnostic | as above, and the inputs behind NASA's curve are not established |
| TP1964_NR_CHANGEOVER_VS_NASA_PRED | not met 8/18 | Information (Phase 138 done) | CR-159363's curve rests on three choices not printed as numbers |
| CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS | not met 5/35 | Diagnostic | its NASA curve comes from the program before NASA's corrections; its measured part lies above the range NASA gives for the trim model |
| CR3813_FIGE22_HF_NR_VS_PAIN | not met 1/4 | Diagnostic | compared with the output of a routine NASA did not print |
| E22_BR, NR_PROP_TP2444_BR, NR_PROP_TP2444_PF | not met | Retire | additions that are not part of the shipped tool, on assumed inputs |
| TP2444_PROP_NR_VS_MEAS | not met 1/7 | Information (Phase 137a′ done) | its lining's acoustic table is not printed; CR-172428's PF-105 does not match TP-2444's weight |
| CR3813_APPD_SOLVER_VS_TABLED1 | met 32/32 | Keep | needs its independence record |
| CR172428_MERLIN_STRUCT_MODES_VS_PAIN | met 200/221 (Phase 142; first run not met 197/221) | Keep | reference file settled by a blind third transcription |
| CR3813_CABIN_MODES_VS_TABLEC1, CR172428_APPB_CABIN_EPS_VS_PAIN, CR172428_CABIN_FREQ_341MPS_VS_PAIN | met | Keep | PAIN's own printed cabin modes |
| CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN | not met (57/168 on the old rule) | On the chart since Phase 140 (done) | tests a grid rule the code does not use; CR-165869 prints the rule (ISSUE-025) |
| CR172428_APPB_CABIN_ETA_VS_PAIN | not met 12/46 | Diagnostic (decided) | old program form |
| CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN | met 3/3 | Check | may run the form of Phase 93, before the band-centre rule became the default |
| CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN | met 3/3 | Keep | the shipped damping rule on a held-out printout |
| CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN | met 16/19 | Keep | needs its independence record |
| CR172428_APPB_WALL_ETA_VS_PAIN | not met 17/32 | Keep | unexplained; Phase 139 done, ISSUE-032 open |
| CR3813_FIGE14_CABIN_LOSS_VS_PAIN | not met 7/18 | Keep | unexplained; Phase 139 found its error pattern differs from CR172428_APPB_WALL_ETA_VS_PAIN's, so it tells something that case does not |

**What the chart would hold.** 18 bars: 11 met (six of them waiting on an independence record) and 7 not met (NACA996_THRUST_TORQUE_VS_MEAS, PEREIRA_FIG8_DIRECTIVITY_VS_MEAS, CR172428_LEVELS_VS_MEAS, TP1964_NR_CHANGEOVER_VS_MEAS, CR172428_MERLIN_STRUCT_MODES_VS_PAIN, CR172428_APPB_WALL_ETA_VS_PAIN, CR3813_FIGE14_CABIN_LOSS_VS_PAIN). Each of the seven has an open phase or a stated limit of PAIN's method.

**What "diagnostic" and "retire" mean here.**
- *Diagnostic:* off the chart; its report and recorded result stay; it is listed on one page with the question it answered.
- *Retire:* the same, and it is no longer run or shown in the GUI's case list. Whether its runner and tests are then removed is part of Phase 150.
- The 111 cases that already have no verdict are sorted case by case below. The author approved that list on 2026-11-10; the removal itself is Phase 150.

**The 111 cases without a verdict, case by case (approved by the author on 2026-11-10: "Approve the list").** Author: "are the no verdict cases worth having still too" and "you should write the list". Sorted from `NO_VERDICT_CASES.md` and the case texts; nothing has been moved. Four outcomes:
- *Test:* worth having because it catches a broken function. It stays in the test suite only: no GUI entry, no figure, no record in the guideline.
- *Show:* worth looking at. It stays visible as information on a short list of its own, apart from the chart.
- *Until:* kept only until the open phase that uses it closes, then decided there.
- *Retire:* its question is answered or its inputs can never be completed. The runner and the tests that assert its old outcome go; its report in `docs/validation_reports/` stays.

Totals: 44 test, 14 show, 6 until, 47 retire.

*Diagnostic re-runs (24): 1 test, 3 show, 20 retire.*

| Proposal | Cases | Why |
|---|---|---|
| Show | `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN`, `CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN`, `CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN` | the shipped code against NASA's own printouts (the main test-article run, the cabin damping list, flight run 10); each is post-hoc and says so |
| Test | `CR172428_APPD_DECK_TRIM_VS_PAIN` | NASA's printed trim table reproduces NASA's printed admittances 84/84: a check of an input the cases rely on |
| Retire | `REPRO_18b_PRE`, `E21_PRE`, `E21_PRE_DECK`, `REPRO_18b_DECK` | the pre-correction floor sign and the 300-mode set on CR-3813's runs: refuted (Phases 61, 83, 84) |
| Retire | `E22_HF_DECK`, `T2_EQ19_DECK`, `R172428_CODE_DECK`, `R172428_EXP_DECK` | NASA's 300 modes as the cause of a miss: refuted (Phases 83, 84) |
| Retire | `Q0_REPRO_18b`, `Q0_E18`, `Q0_E21`, `BAND_REPRO_18b`, `BAND_E18` | q = 0 and the band-centre rule on CR-3813's runs: refuted (Phases 88, 99) |
| Retire | `R172428_CODE_ETAN`, `R172428_CODE_Q0`, `R172428_CODE_Q0_ETAN`, `APPB_PAIRS`, `APPB_PAIRS_Q0_ETAN` | steps on the way to the shipped form; `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` shows where they ended |
| Retire | `FLIGHT10_FLOOR_SIGN` | answered (Phase 108); its result is an input of `CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN` |
| Retire | `FLIGHT_MODES_P2` | became the CR172428_MERLIN_STRUCT_MODES_VS_PAIN re-run of Phase 142; retired 2026-11-11 |

*Checks of the code against a formula, an identity or another method (47): 37 test, 3 until, 7 retire.*

| Proposal | Cases | Why |
|---|---|---|
| Test | `CODE_BEMT_VS_HAND`, `CODE_BEMT_MOMENTUM_IDENTITY`, `CODE_BEMT_TIP_LOSS_VS_HAND`, `CODE_BEMT_INTEGRALS_CHECK`, `CODE_BEMT_SIMILARITY_IDENTITY` | the blade-load code against hand calculations and identities |
| Test | `CODE_F1A_VS_INDEPENDENT_F1A`, `MANUAL_F1A_PEAK_ON_PROP_LINE_CHECK`, `CODE_F1A_VS_GUTIN`, `CODE_F1A_VS_GUTIN_OFF_PLANE`, `CODE_F1A_VS_GARRICK_WATKINS`, `CODE_F1A_THICKNESS_VS_COMPACT`, `CODE_F1A_PROPERTIES_CHECK`, `CR158919_PHASE_KINEMATICS_VS_HAND` | the sound model against a second implementation, closed forms and the kinematic phase step |
| Test | `CR3813_TABLE8_SCALING_IDENTITY`, `CODE_FREEFIELD_CONVERSION_IDENTITY`, `CODE_SOURCE_PASSTHROUGH_IDENTITY`, `MANUAL_FIG3_GRID_CHECK`, `CODE_GRID_EXTENSION_LINE_IDENTITY`, `CR3813_EQ43_BLOCKING_GRID_IDENTITY`, `CR3813_EQ43_GAIN_RANGE_CHECK` | the free field, the grid and the blocking: conversions, plumbing, the grid formulas, the blocking factor and its bound |
| Test | `CR3813_APPE_STRUCT_INPUTS_CHECK`, `CR3813_APPD_SHAPES_TRUNCATION_CHECK`, `CR3813_CABIN_GEOMETRY_VS_HAND`, `CR3813_CYL2D_VS_EXACT_CIRCLE`, `CR3813_CYL2D_BOUNDARY_CHECK` | structure inputs against the printed values, mode-shape normalization, cabin geometry, the cabin solver against the exact circle |
| Test | `CR3813_PE9_TRIM_INPUTS_CHECK`, `CR3813_JOINT_ACCEPTANCE_VS_QUADRATURE`, `CR3813_TRIM_VS_CLOSED_FORM`, `CR3813_TRIM_PASSIVITY_CHECK`, `MANUAL_CABIN_INPUTS_CHECK` | trim inputs, the trim stack against its closed form, passivity, resolved inputs |
| Test | `CR3813_MODAL_DENSITY_VS_COUNT`, `CODE_BROADBAND_BAND_VS_CLOSED_FORM`, `CR3813_EQ17_18_NR_BAND_VS_HAND`, `CR3813_EQ20_MASS_LAW_VS_HAND`, `CODE_SIL_VS_HAND`, `CR3813_EQ8_POINT_FORM_CHECK`, `CODE_AIRCRAFT_DBA_BAND_SUM_CHECK` | the cabin equations against hand evaluations and sums |
| Until Phase 150 | `RP1218_BPM_VS_NASA_CODE` | tests the broadband self-noise code; it stays only if that code stays (the GUI has been tones only since Phase 130) |
| Until Phase 150 | `CR172490_PANEL_D_SHAPE_VS_DESIGN` | tests the sound-bridge option; it stays only if the option stays |
| Until Phase 150 | `MRP_COUPLED_LIMITS` | 12 of 78 rows miss by design (NASA's floor form is not the exact energy); rewritten for the form it holds for, or retired |
| Retire | `E11_FREEFIELD` | two digitizations against each other: a data check, recorded in the data file's header |
| Retire | `FF_E11_MAP` | holds by construction, which CLAUDE.md step 6 does not allow as a test |
| Retire | `MRP_SHAPE_NORM` | tests a property of NASA's printed table, not this code |
| Retire | `CYL2D_WEYL`, `LOUDEST_PT` | missed through their own design; `CR3813_CYL2D_VS_EXACT_CIRCLE`, `CR3813_CABIN_MODES_GRID_CONVERGENCE` and `CR3813_EQ8_POINT_FORM_CHECK` cover the same ground |
| Retire | `SHARP_PANEL_D` | a design figure that is neither PAIN nor a measurement, for an option that is not the default |
| Retire | `T2` | a fitted path compared with the data it was fitted to |

*Inputs not printed or measured (18): 5 show, 13 retire.*

| Proposal | Cases | Why |
|---|---|---|
| Show | `CR178004_C695A_CABIN_DBA_VS_MEAS`, `CR178004_C695A_CABIN_TONES_VS_MEAS`, `CR178004_C695A_EXTERIOR_TONES_VS_MEAS`, `CR178004_C695A_SEAT_TONES_VS_MEAS` | the only comparison with a real aircraft cabin and the only cases that run the whole chain; blade and cabin section assumed, so no verdict |
| Show | `CR158919_CIRC_PHASE_VS_MEAS` | the only measured phase between points on a fuselage; blade assumed |
| Retire | `REPRO_18b`, `E18_TONES`, `UNC_COVER`, `T1`, `T1_FROM_E12`, `T1_MEAS_DAMPING`, `T1_F1A_FILL` | CR-3813's runs on an off-line field that is not printed and never will be; `CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS` on the printed field has replaced them. The frozen-baseline regression test of rule R11 is a separate test and stays |
| Retire | `T2_EQ19`, `T2_MEAS_EXT`, `T2_MEAS_EXT_BR`, `T2_PRED_BB` | the test article's exterior broadband is not measured above 1250 Hz |
| Retire | `PROP_BB_FIG14`, `PROP_BB_FIG17` | broadband on an assumed blade |

*Displays and records with no criterion (19): 3 test, 6 show, 3 until, 7 retire.*

| Proposal | Cases | Why |
|---|---|---|
| Show | `NACA996_SECTION_POLARS_DISPLAY`, `PEREIRA_SECTION_POLARS_DISPLAY`, `PEREIRA_THRUST_TORQUE_VS_MEAS`, `NACA996_FIG6_RMS_VS_MEAS`, `NACA996_FIG7_LOADING_TREND_VS_MEAS` | the section data the source cases run on, Pereira's loads beside the measured ones, and the Report 996 trends with distance and loading |
| Show, until Phase 144 | `NACA996_FIG10_BLOCKING_CIRC_VS_MEAS` | then a line on `NACA996_FIG10_BLOCKING_FLAT_VS_MEAS` |
| Test | `NACA996_F1A_CHORDWISE_VS_COMPACT`, `CR3813_CABIN_MODES_GRID_CONVERGENCE`, `CR3813_TABLED1_TRANSCRIPTION` | the size of the compact-chord approximation, the cabin grid against a converged grid, the printed mode table as loaded |
| Until Phase 139 | `CR3813_FIGE15_WALL_LOSS_VS_MEAS`, `CR172428_APPB_TRIM_FACTOR_VS_PAIN` | the measured structural loss and the trim block against NASA's printout: both are evidence for the trim-loss question |
| Until Phase 136 | `R172428_PAIRS` | used to state the share of the largest mode pair |
| Retire | `GEXT_BOUND`, `H3_ATTRIB`, `T1_F1A_MEAS_DAMP` | belong to the retired T1 family |
| Retire | `BBN_LONG`, `BBN_LEVELS`, `PER_FIG6` | no criterion and an assumed blade (BBN); spectra that Figs. 8 and 9 already cover (Pereira) |
| Retire | `MRP_RITZ` | the fitted surrogate that the App. D solver replaced; goes with the surrogate |

*Already tests only (3):* `UT_POLAR`, `UT_TRIM`, `UT_EQ8` stay as they are.

**A rule before any new case is added (written into CLAUDE.md on 2026-11-10 at the author's instruction, in general form for tests and cases).** A case is registered only if all four hold:
1. it passes the chart rule;
2. it answers a question no kept case answers;
3. its outcome cannot be told in advance from the kept cases;
4. the data's own scatter or reading error is clearly smaller than the tolerance.

Applied to the cases the open phases proposed:

| Proposed case | Phase | Passes? | Proposal |
|---|---|---|---|
| Five unscaled-load acoustic cases | 141c | No (3): the load error of NACA996_THRUST_TORQUE_VS_MEAS passes into the level | a second line on the existing scaled cases, no verdict; the author's earlier "add" to be confirmed or withdrawn |
| Loads on measured section polars | 141e | No (1): an input variant | diagnostic |
| Forward-flight loads, RM L9G06a | 141f | Yes, if the report is obtained | one case |
| TP-2444 on its own trim | 137a′ | Yes, if every input is printed | one case, replacing three |
| One more complete PAIN printout | 136e | Yes, if one exists | one case |
| R2 against flight run 10's printed field | 144a | Only for cards not yet compared | otherwise a unit test, as today |
| R2 or R1 against CR-159668's semicylinder | 144e | No (4): the report calls its own data scattered with no clear trend | no case; used as a document |
| R2 at the flat wall; the circular wall | 144b | No (3): the numbers are on record | information lines on NACA996_FIG10_BLOCKING_FLAT_VS_MEAS |

**Not done yet.** No case has been moved, retired or added. The approval of 2026-11-09 covers the 43-case sorting. The rule for new tests and cases is in CLAUDE.md since 2026-11-10. The list for the 111 cases without a verdict was approved on 2026-11-10. Both lists come from the case texts: a row the code contradicts goes back to the author before it is acted on.

---

## ISSUE-028: Source, test and script files are named and grouped by phase number, and old paths remain

**Status:** closed 2026-11-12: old paths fixed (Phase 150d); the case files are named by subject (ISSUE-040, `phase150b_file_names.md`); the per-stage split was decided against (it changes no behaviour). Earlier: partly closed 2026-11-11 by Phase 150: old paths fixed (`.gitignore`, script comments); the per-stage layout is ISSUE-040. Recorded 2026-11-09. Code organisation. No behaviour changes. Solution: Phase 150.

**Evidence.**
- **Case files named by phase.** 29 files from `src/validation_case_iso40.jl` to `validation_case_iso121.jl`, and test helpers `test/unit/test_case_helpers_iso66.jl`, `_iso67`, `_iso119`, `_iso121`, `_late`. To find CR172428_LEVELS_VS_MEAS one has to know it was Phase 44.
- **One file for the rest.** `src/validation_case_extras.jl` is 2,604 lines: E11, E12, E14, GEXT, BBN, Report 996, Pereira, polars and the registry.
- **One test file.** `test/runtests.jl` is 3,935 lines.
- **Retired scripts are tracked.** `scripts/retired/` holds 12 files, among them `debug_f1a_scale.jl` and `debug_f1a_scale2.jl` to `debug_f1a_scale5.jl`. CLAUDE.md step 8: no stray helper scripts.
- **Old paths.** 137 mentions of `rea-work` across the Markdown, Julia and QML files (the folder is `PAIN_Program`), and an absolute path to `rea-work` on the author's earlier machine in `IMPLEMENTATION_PLAN.md` (R7, §2, §3 Run) and `README.md`. CLAUDE.md step 8: no machine-specific paths.
- **Phase tags in what the user sees.** Case titles end in "(44d)", "(124)", "(96a, post-hoc)"; GUI text reads "(36d / 63)".
- **Comments point at moved sections.** `IMPLEMENTATION_PLAN.md §8b` in `runtests.jl` and `src/`; those sections are in COMPLETED_PHASES.md since 2026-10-29.

**Proposed action.**
1. Case runners in one folder, one file per chain stage, named as the chart names the stages: `src/cases/blade_polars.jl`, `blade_loads.jl`, `free_field.jl`, `skin_field.jl`, `wall_modes.jl`, `cabin_modes.jl`, `damping_trim.jl`, `interior_tones.jl`, `bands_dba.jl`, and `registry.jl`. A case goes where its span ends.
2. `test/runtests.jl` becomes an include list; the testsets move to `test/cases/<stage>.jl` with the same names.
3. A mapping table (old file and line range → new file) committed with the move. The move is one commit with no edit inside any function; testset counts before and after are recorded and must be equal.
4. Delete `scripts/retired/` (git history keeps it).
5. Replace `rea-work` with `PAIN_Program` and the absolute paths with repository-relative ones. Check every `data\…` and `references\…` path in the plan against the tree.
6. Phase tags leave titles and GUI text (with ISSUE-013); they stay in the case record as a field.

**Rules that apply.** Rule R1 of the plan: no change under `src/` without the author's confirmation; this phase is marked [CONFIRM]. Line endings as R6. Frozen baselines (R11) must compare equal after the move.

**Not done yet.** No file has been moved.

---

## ISSUE-027: The source chain's two not-met cases come down to XFOIL's drag; measured section polars are in the repository and are used only as a check

**Status:** closed 2026-11-11 by Phase 141 (`COMPLETED_PHASES.md` §8ce): the coverage check was run (141d); building the measured-polar set waits on more section data and is carried by ISSUE-030 (on hold). Recorded 2026-11-09.

**Evidence.**
- `TN1546_SECTION_POLARS_VS_MEAS`: not met 13/26 on the held-out NACA 16-312 section (|Δc_l| ≤ 0.05 at ≥ 75 %).
- `NACA996_THRUST_TORQUE_VS_MEAS`: not met 24/32 within ±15 % (C_T 11/14, C_P 13/18); worst 39 %.
- Phase 73 (bound): a c_l shift at the measured XFOIL − TN 1546 level moves thrust ≤ 7.9 %, "so the section c_l is not the cause; XFOIL's c_d is about 25 % below TN 1546's and accounts for about half the torque gap". c_d is "shown, no criterion" in TN1546_SECTION_POLARS_VS_MEAS.
- TN 1546's measured c_l and c_d against Mach for 16-312, 16-506 and 16-509 are in `data/airfoil_measured/`. The blade is a NACA 16-series design (4-(5)(08)-03: design c_l 0.5, 8 % thick at 0.7R).
- ISSUE-001: N_crit = 8 was fitted to 16-506 and 16-509, so the XFOIL set is already tied to this data, but through a fit.

**Proposal.** A second polar set for the Report 996 blade built from the measured TN 1546 sections directly (interpolated in thickness and Mach where the blade's sections fall inside the measured range; XFOIL kept outside it and marked), with no fitted parameter. `NACA996_THRUST_TORQUE_VS_MEAS` is then re-run on it with ±15 % unchanged.

**Why this is not calibration, and where it could become one.** The polars are measured section data, taken from a different report than the loads they are compared with, and nothing is chosen by its effect on the loads. It becomes calibration if the interpolation rule, the range limits or the Reynolds correction are adjusted after the loads are seen. So the rule is written and dated first, the fraction of blade span covered by measured data is reported, and the first result stands whatever it is.

**Open questions.**
- The measured sections are 6, 9 and 12 % thick; the blade runs from 13.4 % at the root to 8 % at 0.7R and thinner outboard. How much of the span falls inside the measured range? To be computed from `blade_form.csv` before deciding; if it is under half the span the proposal is dropped.
- The result is known in direction (more drag gives more torque). Is the re-run a verdict or post-hoc? Proposed: post-hoc for `NACA996_THRUST_TORQUE_VS_MEAS` (its history is already post-hoc); the new set is judged on its own first run.

**Not done yet.** Nothing has been built or run.

**Decision (author, 2026-11-09).** Coverage check first; go on only if at least half the blade span is inside the measured range. **Found in the repository's own source:** NACA TN 1546 covers 24 sections with thickness from 6 to 30 % (search summary of the NTRS record; to confirm in the PDF's Table I); only three are digitized here. Sections thinner than 6 % are outside it. **Source found:** NACA RM L9G06a (D-26), forward-flight tests of this blade at Mach 0.175 to 0.925; a loads case on it would test any polar set on data it was not built from.

**Caution (2026-11-09 later).** A loads case on the measured polars and a forward-flight loads case (RM L9G06a) are each a new case. Under the rule for new cases of ISSUE-029 only the forward-flight one qualifies (a condition no kept case covers); the measured-polar run is a diagnostic of an input.

---

## ISSUE-026: The high-frequency noise-reduction cases miss because of the method, three of them run on assumed inputs, and the chart shows none of this

**Status:** closed 2026-11-10 by Phase 137 (`COMPLETED_PHASES.md` §8ca): the three cases on additions are retired, `TP2444_PROP_NR_VS_MEAS` stays information with the missing input named, the method-limit mark and the 1 kHz range are on the chart and plots. Recorded 2026-11-09.

**Summary.** `E22_BR` (0/4), `TP2444_PROP_NR_VS_MEAS` (1/7), `NR_PROP_TP2444_BR` (1/7), `NR_PROP_TP2444_PF` (1/7), `CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS` (5/35) and `CR3813_FIGE22_HF_NR_VS_PAIN` (1/4) are six of the nine not-met cases with the fewest points. The record's explanation is that PAIN itself misses here. Two things follow that the record has not acted on.

**Evidence.**
- **PAIN's own miss.** `CR3813_FIGE22_HF_NR_VS_PAIN`: NASA − measured is +32.5, +33.5, +43.5, +37.0 dB at 1250–2500 Hz. `E22_BR`: "NASA's own high-frequency NR test, which PAIN as printed misses by about 30–40 dB". NASA states the trim model holds to about 1 kHz (§2.14). A faithful recreation cannot meet these gates.
- **Assumed inputs.** `TP2444_PROP_NR_VS_MEAS` "Not covered": "The TP-2444 fiberglass trim has no printed properties (the App. B trim is used); the microphone positions are not stated; B is assumed." `NR_PROP_TP2444_BR`: "Connections not documented for this article (V-ASSUMED)". `NR_PROP_TP2444_PF`: "The broadband field shape is taken from the nearest printed harmonic (V-ASSUMED)".
- **The rule.** Phase 118a (§2.40): "A case keeps a verdict only if every input that enters its compared quantity is printed or measured in the source it is compared with … Applied by kind". It took 14 cases off the map. The three TP-2444 cases were kept.
- **Two of the cases test a model that is not PAIN.** `_BR` adds Sharp's sound bridges and `_PF` a propeller-field coupling; §2.19 keeps them as "cases that add a model beyond PAIN". They are not (P), and as (E) they test an extension the code does not use by default.

**Proposed action.**
1. Apply the Phase 118a rule to `TP2444_PROP_NR_VS_MEAS`, `NR_PROP_TP2444_BR` and `NR_PROP_TP2444_PF`, by kind: the trim is an input of the compared NR and is not printed for this article. They become information cases with their runs, tables and recorded outcomes kept. All three are not met, so no pass is lost. Author's decision, dated.
2. `E22_BR`: check the bridge inputs against CR-172490 for the CR-3813 article in the same way. If the connections are assumed, it follows the same rule.
3. For every measurement case where NASA printed its own prediction, a generated column "NASA's printout on the same gate" (E-22: NASA is 32–44 dB over the measured mean; CR172428_DB_VS_MEAS and _DBA_EXP: NASA meets 1/3; CR172428_LEVELS_VS_MEAS: from Table 10). A row where NASA's PAIN misses the gate too is marked "method limit" on the chart. This needs no new verdict case (see ISSUE-009).
4. State in METHODOLOGY, once, the frequency above which the trim model is outside NASA's stated range, and mark bands above it on every NR plot.

**Not done yet.** No case has been moved or marked.

**Decision (author, 2026-11-09).** "yes if all inputs arent available then it should not have a verdict … there might not be a use case for these anymore you decide on that". All three TP-2444 cases lose their verdict.

**What I decided on their use, and one finding that changes the picture.** `references/NASA_TP_2444.pdf` p. 8 does print the lining of the stiffened model: three layers of fiberglass between the ring frames and a fourth over the frames, each 0.27 kg/m² and nominally 13 mm thick with a 0.05 mm vinyl film on one side; a finish trim of 0.81 mm epoxy-fiberglass sheet; the skin lined around the whole circumference and the floor bare. So the case text's "no printed properties" is too strong. What p. 8 does not give is the acoustic material table the App. A trim model needs.
- `TP2444_PROP_NR_VS_MEAS`: kept, without a verdict, until Phase 137 has checked whether the trim can be built from the printed values alone. If it can, it is registered again as a new case with complete inputs and a criterion fixed first; if not, it stays information.
- `NR_PROP_TP2444_BR` and `NR_PROP_TP2444_PF`: retired as cases. They test two additions that are not part of the shipped tool, on inputs that are assumed. Their recorded outcomes stay in the phase reports.
- `E22_BR`: goes through the chart rule in Phase 135f (the sound bridges are not the shipped default).

**Done 2026-11-10 (Phase 137a).** `NR_PROP_TP2444_BR`, `NR_PROP_TP2444_PF` and `E22_BR` are retired as cases (author 2026-11-10: "Yes, delete them"): code, tests and §2.13 entries removed; their recorded outcomes stay in the phase reports. Open: 137a′.

**Done 2026-11-10 (Phase 137a′).** TP-2444 does not name its fiberglass. CR-172428 §3.1.2 p. 16 describes the same cylinder's lining as PF-105, with the same layout, film and finish sheet, but 9.61 kg/m³ × 12.7 mm is 0.12 kg/m² per layer (about 0.19 with the film) against TP-2444's 0.27, and it adds a 120° vinyl patch. Author: CR-172428 may be used "only … if its valid", then "Yes, not valid". `TP2444_PROP_NR_VS_MEAS` stays information with no new case; its case text names the conflict in place of "no printed properties".

**Read 2026-11-09: CR-165869 pp. 2–3** describe the linings of the Langley models of the same series: 0.0127 m (0.50 in.) PF-105 fiberglass covered with a 0.0000508 m (0.002 in.) vinyl film, and lead vinyl of 2.44 kg/m². TP-2444 p. 8 gives the same layer thickness (13 mm), the same film (0.05 mm) and the same lead-vinyl weight, without naming the fiberglass in the text read so far. If TP-2444 names PF-105 anywhere, its trim is the material the trim model already has a table for, and the missing input of `TP2444_PROP_NR_VS_MEAS` is found. To check in Phase 137a′; one thing does not fit yet: TP-2444 gives 0.27 kg/m² per layer, and 13 mm of PF-105 at 9.6 kg/m³ is 0.12 kg/m² before the film (my arithmetic).

---

## ISSUE-025: CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN's not-met verdict is on a grid rule that was never adopted; the shipped grid's difference from NASA's lists has no case

**Status:** closed 2026-11-11 by Phase 140 (`COMPLETED_PHASES.md` §8cd): NASA's printed grid rule is the shipped rule, CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN tests the shipped code and is back on the chart (not met; cause in ISSUE-033), and the grid bound is stated as an uncertainty. Recorded 2026-11-09.

**Evidence.**
- The case tests "the node rule 0.45h and NY = 10 else the next grid that solves". Result: NY = 12 at both floor angles, 2-D frequencies 0/53 and 5/61 within 0.1 %. §2.34: "The rule is not adopted; defaults are unchanged."
- The code ships the rule 0.40h (§2.32). No case states what the shipped grid gives against the two printed lists. Phase 120 has it in words: at 62.6°, 2-D orders 1–4 within 1.1 %, higher orders 1.7–3.4 %.
- Diagnostic on record: NASA's narrow-body grid is NY = 8 (0.40h–0.55h); no App. C grid reproduces the small-diameter list (best 2 %). Phase 111 closed the question: the documents give no rule for the grid.
- The GUI's auto θ₀ picks 62.6° for a 2.5–2.7 m fuselage (Phase 120), which is the angle with the worst match.
- The tolerance is 0.1 %. Nobody has recorded what a 2–3 % cabin-mode frequency difference does to an interior tone level.

**Proposed action.**
1. Label the case with what it tests: "candidate grid rule (not adopted)", form field as in ISSUE-017.
2. Add an information row, no verdict: the shipped grid against the two printed lists, per 2-D order (the Phase 120 numbers, from a run).
3. A bound, no verdict, form fixed before the run: for the small-diameter aircraft, interior tone levels with NY = 8, 10 and 12 and node rules 0.40h, 0.45h and 0.55h. Report the spread per harmonic. It says whether the unexplained grid matters at the dB(A) level.
4. If the spread is above 1 dB, state it as an uncertainty of the aircraft path in METHODOLOGY §CYL2D and in the GUI's uncertainty band inputs. No grid is chosen from the comparison.

**Not done yet.** Nothing has been run.

**Decision (author, 2026-11-09), from the chart rule of ISSUE-015.** CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN tests a grid rule the code does not use, so it leaves the coverage chart; steps 2 to 4 stand. **Source found:** CR-165869 (D-23) covers "cabin acoustics with floor partition" and may state how the grid was chosen, which Phase 111 could not find in CR-3813 or the User Manual.

**Read 2026-11-09: CR-165869 pp. 60–61 print a grid rule.** Downloaded to `references/NASA_CR_165869.pdf`. Phase 111 closed this question as "not explained by the documents"; this report was not among them.
- Spacing: "The approximate grid spacing chosen is a/7. The exact grid spacing is h = Ga = a (1 + cos θ₀) / Integral Part[7 (1 + cos θ₀)]", so the number of intervals from floor to crown is NK = Integral Part[7 (1 + cos θ₀)].
- Boundary: on each grid line the last point inside the cylinder and the first point outside are compared, and "If the outside point is closest, then it must be included as part of the cylinder." The same is done along the other direction.

| Floor angle θ₀ | 7 (1 + cos θ₀) | NK by the rule | NASA's grid on record | This code (`cyl2d.jl`) |
|---|---|---|---|---|
| 50° (Merlin) | 11.50 | 11 | NY = 11, node rule 0.43h–0.50h (Phase 103) | NY = 10, 0.40h |
| 56.6° (test article) | 10.85 | 10 | NY = 10 (Fig. C-3) | NY = 10, 0.40h |
| 62.6° (small diameter) | 10.22 | 10 | not reproduced by any grid tried (Phase 105) | NY = 10, 0.40h |
| 73.7° (narrow body) | 8.96 | 8 | NY = 8, node rule 0.40h–0.55h (Phase 105) | NY = 10, 0.40h |

The third column is arithmetic done today, not a run. The rule gives the NY that the earlier diagnostics found for all three aircraft where one was found, and its boundary test (nearest of the two points, about 0.5h) lies inside both ranges those diagnostics gave. It is a rule from a document, not a fit. Caveats: CR-165869 is the 1982 report, three years before the User Manual; the nearest-point test is not the same as a radial threshold of 0.5h; 62.6° already has NY = 10 in this code and still misses, so the boundary rule would have to explain it.

**What follows.** CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN's cause changes from "not explained by the documents" to "the code does not use the documented grid rule at floor angles other than 56.6°". Phase 140 is rewritten: adopt the printed rule (a code change, to be confirmed), then run CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN once more on its unchanged criterion. With the rule adopted the case tests the shipped code and returns to the chart.

---

## ISSUE-024: CR172428_MERLIN_STRUCT_MODES_VS_PAIN misses its rule by two modes, and its reference file has two known misreads

**Status:** closed 2026-11-11 by Phase 142 (`COMPLETED_PHASES.md` §8cf): a blind third transcription settled the reference file (mode 41's total is 1802.69), and the one re-run on it is met, 200/221. The first run (not met, 197/221) stays on record. The remaining mass differences are ISSUE-039. Recorded 2026-11-09.

**Evidence.**
- Rule: f_r within 2 % and generalized mass within 10 % for ≥ 90 % of the listed modes. First run: 197/221 = 89.1 %. 90 % of 221 is 198.9, so 199 are needed.
- `FLIGHT_MODES_P2` (Phase 110): on the checked transcription ("four cells re-read; mode 230's M and mode 174's total corrected") the count is 199/221 = 90.0 %. Recorded as post-hoc, no verdict.
- Phase 101 planned two transcription passes and ran one. `IMPLEMENTATION_PLAN.md` rule R9: a digitization that was not checked is not valid reference data.
- What is a real difference: frequencies 219/221 within 2 %; the shell and plate normal-displacement parts of the generalized mass match NASA's printed SHELL W and PLATE W (221/221 and 218/221 within 10 %); about 20 total masses differ by 10–80 %, "mostly floor-heavy or near-degenerate modes", and the difference is in the in-plane part.

**The problem with both readings.** The first-pass verdict rests on a file with two errors in it. The second pass cannot take the verdict over as it stands: the four cells were re-read after the first run had shown which rows failed, so the correction was not blind.

**Proposed action.**
1. A full second transcription of App. C pp. 213–216 (all 221 rows, frequency and mass columns), made without the code's output or the first pass in view, then compared cell by cell with both existing files. Every disagreement is settled against the PDF and listed.
2. CR172428_MERLIN_STRUCT_MODES_VS_PAIN is re-run once on the settled file, with its criterion unchanged, and recorded as a re-run on corrected reference data with the date. Whether that re-run carries the verdict is the author's decision, taken before the re-run. Proposed: yes, because the correction is made against the source page and not against the result.
3. The in-plane generalized mass: compare the in-plane part mode by mode with (NASA's total − SHELL W − PLATE W) for the 20 modes. Check which in-plane terms App. D's Eqs. (D.17)–(D.29) put into the generalized mass for the floor (u and v of the plate) against `mrp_appd.jl`. A unit test per term found.
4. Pairing: the rule pairs each printed mode with the solver mode "of the same symmetry and axial order nearest in frequency". For near-degenerate pairs, report how many of the 20 swap partners under a 0.5 % frequency change.

**Not done yet.** No transcription has been made.

**Decision (author, 2026-11-09).** Yes: one re-run on a blind second transcription carries the verdict; the 197/221 stays on record as the run on the faulty file. **Sources found:** CR-165869 (D-23) for the stiffened shell with floor; Peterson and Boyd, J. Sound Vib., 1978 (D-30), the Rayleigh–Ritz study of a cylinder with an interior floor that the later literature names as the first such model, as an independent check of the floor terms (verification only).

**Read 2026-11-09: CR-165869 p. 73.** "the theory developed by Peterson and Boyd [8] which includes the full cylinder with floor, is far superior for present needs and will be integrated into the model in the future." Reference [8] is J. Sound Vib. 60(1), 45–62 (1978). So CR-3813's App. D shell-with-floor model descends from that paper, and the in-plane terms of the generalized mass can be checked against it term by term (Phase 142d).

---

## ISSUE-023: CR3813_FIGE14_CABIN_LOSS_VS_PAIN (7/18) and CR172428_APPB_WALL_ETA_VS_PAIN (17/32) point at the same trim term, and the one cause tested for it was refuted

**Status:** closed 2026-11-11 by Phase 139 (`COMPLETED_PHASES.md` §8cc): the band-centre idea is not supported (15 of 32 against the 24 fixed beforehand); both cases are unexplained. The search for the cause continues in ISSUE-032. Recorded 2026-11-09.

**Summary.** Both cases compare a trim-controlled loss factor with NASA's calculated values and both are low where the trim dominates. The cause on record ("I, probable: Fig. A-2 digitized at six frequencies") was tested in Phase 118 and not supported. No cause is left standing, and the two cases have not been looked at together.

**Evidence.**
- `CR3813_FIGE14_CABIN_LOSS_VS_PAIN`: Eq. (78) band-average acoustic loss against NASA's calculated Fig. E-14 curve, ±25 %. 7/18, median error 39 %, max 130 %. With NASA's per-band PF-105 table in place of Fig. A-2: 6/18 (`phase118_e14_deck.md`).
- `CR172428_APPB_WALL_ETA_VS_PAIN`: η_r′ of Eq. (82), ±25 %. Modes 1–12 within 13 %; modes 13–32 are 30–50 % low. §2.27: "the trim term of Eq. (82), 1.4–2.1× low above 470 Hz". Ruled out: modal masses (within 1 %), trim admittance (App. B p. 197, within 2 % to 1 kHz), truncated shapes, an included Σ η_r″, other forms of Eq. (A.8). §2.29: with NASA's PF-105 table "CR172428_APPB_WALL_ETA_VS_PAIN's gap above 470 Hz remains".
- The cabin-mode loss η_n is reproduced with the same trim model once the band-centre rule is used (`CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN` 46/46 within 10 %). So the trim admittance is right where it enters Eq. (77), and low where it enters Eq. (82).
- The two cases use different articles and trims (E14: CR-3813 Phase III trim, η_T = 0.5; ETA: CR-172428 Table 6), so a shared cause would be in the equations' form, not in an input.

**Investigation plan.**
1. Put the band-centre rule question to Eq. (82) and Eq. (78): NASA evaluates η_n at the 1/3-octave centre (Phases 95–96). Whether the same holds for η_r′ and η̄ has not been tested. Hypothesis, with its threshold fixed and dated before the run: with ω and the trim conductance at the band centre, CR172428_APPB_WALL_ETA_VS_PAIN's count rises from 17/32 by a stated margin. It is tested on CR172428_APPB_WALL_ETA_VS_PAIN's unchanged criterion, as a diagnostic.
2. Held-out check before any default changes: the η_r′ NASA prints for the η_T = 2.0 run (CR-172428 p. 85, if η_r′ is printed there) or for flight run 10's deck. Criterion written and dated first.
3. Compare the ratio (this code / NASA) of CR172428_APPB_WALL_ETA_VS_PAIN mode by mode against frequency and against the mode's floor share. A step at the band edges points at the band rule; a smooth trend in frequency points at the trim impedance model of App. A.
4. CR3813_FIGE14_CABIN_LOSS_VS_PAIN: the same ratio per band, on the same axes. If the two ratio curves agree, record one cause for both.
5. If nothing survives, both are class U (ISSUE-019), with the ratio curves in the report.

**Not done yet.** Nothing has been run.

**Decision (author, 2026-11-09).** The band-centre idea counts as supported at 24 or more of CR172428_APPB_WALL_ETA_VS_PAIN's 32 modes within ±25 %. Fixed today, before any run. **Source found:** NASA CR-165869 (Pope and Wilby, 1982; D-23), "Phase II: Models for Sidewall Trim, Stiffened Structures, and Cabin Acoustics with Floor Partition": the report in which the trim model behind Eqs. (77), (78) and (82) was developed. Not in the repository, not read.

---

## ISSUE-022: Three code-against-NASA cases are not met and are classed as a method limit, which cannot explain a difference from NASA's own program

**Status:** closed 2026-11-10 by Phase 138 (`COMPLETED_PHASES.md` §8cb): the three cases carry no verdict under the input rule, so no cause class is needed (`phase138_ref2_inputs.md`). Recorded 2026-11-09.

**Summary.** `TP1964_NR_VS_NASA_PRED` (6/18 within ±3 dB), `TP1964_NR_CHANGEOVER_VS_NASA_PRED` (8/18) and `CR3813_FIGE22_HF_NR_VS_PAIN` (1/4) compare this code with NASA's printed predictions. Their recorded cause is M: "negative NR is a property of Eq. (18)" and "PAIN's high-frequency trim noise reduction exceeds the measurement". Both statements are about the method against measurement. If NASA's curve came from the same equations, the method is on both sides of the comparison and cancels. What is left is the inputs NASA used, the program NASA used, or this code.

**Evidence.**
- `TP1964_NR_VS_NASA_PRED`: "Identical computation to TP1964_NR_VS_MEAS; reference column is Fig. 8 dashed (NASA CR-159363 Phase I / ref. 2)". The inputs are this project's reading of TP-1964 (Donnell shell, exact circular cavity, η from the measured T₆₀ of Fig. 17). No record shows that ref. 2's prediction used those inputs. `references/NASA_CR_159363.pdf` is in the repository.
- `TP1964_NR_CHANGEOVER_VS_NASA_PRED`: the four Eq. (19) bands are 3/4 within ±3 dB; the misses are Eq. (18) bands (1–2 kHz, 100–315 Hz).
- `CR3813_FIGE22_HF_NR_VS_PAIN`: code − NASA +7.7, +2.1, −6.5, −5.6 dB. "Not covered: NASA's 1983 high-frequency routine is not printed." With NASA's 300 modes the code is 6–19 dB below NASA (E22_HF_DECK, Phase 83).
- Class M in `phase118_full_input_misses.md` for all three; class N for CR3813_FIGE22_HF_NR_VS_PAIN in §2.14.
- Phase 118a's rule: a case keeps a verdict only if every input is printed or measured in the source it is compared with. Whether NASA's ref. 2 inputs are printed has not been checked.

**Investigation plan.**
1. Read CR-159363 for the Phase I prediction of the TP-1964 cylinder: structural and acoustic loss factors, mode sets, band rule, whether Eq. (18) was used to 5 kHz. List each input beside this code's.
2. If an input differs and is printed, the case is re-run with NASA's printed input. That is an input correction against the source document, not a fit; the criterion stays; the result is a dated re-run.
3. If the inputs are not printed, the two REF2 cases fail the Phase 118a rule and carry no verdict (applied by kind, as 118a was).
4. For the bands that still miss with NASA's inputs: band by band, the terms of Eq. (18) (resonant modes in band, joint acceptance, loss factors) against any intermediate value CR-159363 prints.
5. `CR3813_FIGE22_HF_NR_VS_PAIN`: the same question for Eqs. (19)–(23). The documents do not print the routine, so the likely end is class U with the sign pattern recorded (+ at 1250–1600 Hz, − at 2000–2500 Hz).

**Not done yet.** CR-159363 has not been read for these inputs.

---

## ISSUE-021: A verdict reached after a post-hoc change looks the same on the chart as a first-run verdict

**Status:** closed 2026-11-11 by Phase 145 (`COMPLETED_PHASES.md` §8ci; `phase145_summary_writer.md`, `phase145_independence_records.md`). Recorded 2026-11-09. Labels. No verdict changes. Solution: Phase 145. Related: ISSUE-001.

**Summary.** CLAUDE.md: "any value chosen after seeing a result makes that result post-hoc (calibrated), not a pass." The case texts keep this distinction; §0, the CSV and the chart drop it.

**Evidence (met cases, 16 on the chart).**

| Case | First run | Now | What changed in between |
|---|---|---|---|
| CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN | not met 8/19 (2026-10-29) | met 16/19 | Phase 100 deck table, then Phase 106 (2-D cabin-mode part at 341 m/s), recorded as "post-hoc" |
| NACA996_FIG14_HARMONICS_VS_MEAS | not met 5/24 | met 24/24 | amplitude convention (37b), polars (Phase 69), observer side (Phase 72), thickness term (Phase 76) |
| NACA996_FIG12_HARMONICS_VS_MEAS | not met 19/40 | met 32/40 | the same |
| NACA996_FIG13A_H1_VS_MEAS | not met 6/14 | met 14/14 | the same; met since Phase 72 |
| PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS | not met 2/3 | met 3/3 | Phase 76 thickness term |
| CR3813_APPD_SOLVER_VS_TABLED1 | not met 2/32 | met 32/32 | Phases 78d and 80: stiffener inertias, orthotropic floor, shape convention, then NASA's deck from the User Manual |
| CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS, CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS | met (first run 2026-11-02) | met | case text: "Not held out in full" |

Among the not-met cases the same holds for CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN (3/9 → 5/9), NACA996_THRUST_TORQUE_VS_MEAS (6/32 → 24/32; `**Category:** calibrated`) and CR172428_APPB_CABIN_ETA_VS_PAIN (11/46 → 16/46 → 12/46).

Each change above was a documented defect fix or a documented input, not a fit, and each is dated in its case text. The point is that the reader of the chart cannot tell which met verdicts are first-run results (for example CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN, CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN, CR172428_APPB_CABIN_EPS_VS_PAIN, NACA996_FIG10_BLOCKING_FLAT_VS_MEAS) and which were reached after the result had been seen.

**Proposed action.**
1. Two fields per case, written from the case text: `first_run` (date, verdict, count) and `changes_since` (list of phases).
2. The chart marks a verdict reached after a change (hatched bar or a "†"); §0 gains a "First run" column.
3. Decision for the author: is a met verdict that was not met at first run shown as "met" or as "met (post-hoc)"? Under the CLAUDE.md sentence above it is the second. Proposed: "met (post-hoc)", counted apart from first-run met in §0's totals.

**Not done yet.** No field or mark has been added.

**Decision (author, 2026-11-09).** "this needs to be proven that its not circular somehow on the coverage map or somewhere accessible by the reader". So no label alone. Each verdict that was reached after a change gets an independence record: every change between the first run and the current result, the document or independent check each change rests on, and a yes or no to "was the compared data used to choose it". A case whose record cannot show independence carries no verdict. The record opens from the chart row and is listed on the short validation page (Phase 145c).

---

## ISSUE-020: The Points and Error columns count rows that are not in the verdict, and some labels do not say what the number is

**Status:** closed 2026-11-11 by Phase 145 (`COMPLETED_PHASES.md` §8ci; `phase145_summary_writer.md`, `phase145_independence_records.md`). Recorded 2026-11-09. Labels (CLAUDE.md step 7). No verdict changes. Solution: Phase 145.

**Evidence** (`case_error_summary.csv`, §0).
- **Rows outside the verdict are counted.** `TN1546_SECTION_POLARS_VS_MEAS` shows 40/61; the verdict is on the held-out 16-312 section, 13/26. The other 27/35 are the two sections N_crit was fitted to. `CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN` shows 57/168; the two held-out aircraft are 0/53 and 5/61, and 51 of the 57 are the Merlin list, which the case text calls "seen" and "post-hoc".
- **Rows are not points.** `CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS` shows "met 4/6, max |err| 9.5 dB" and `CR3813_FIGE16_TONES_APPB_FIELD_MEAS_DAMPING_VS_MEAS` "met 5/6, max |err| 11.0 dB"; the case text says met 3/3 (three tones, each through gate A or gate B). The table has a row per gate.
- **A met case with a very large error.** `CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN`: "met 16/19, max |err| 850 %". The criterion is ≥ 80 % of pairs within 10 %, so three pairs may miss by any amount. The line is true and reads as a mistake.
- **Missing or broken numbers.** `CR172428_APPB_WALL_ETA_VS_PAIN`: "17/32 within criterion", no error size. `CR172428_APPD_DECK_TRIM_VS_PAIN`: "max |err| NaN  · med NaN". `LOUDEST_PT`, `UNC_COVER`: no error.
- **Units that are not units.** "dimensionless", "abs", "stations", "m³ | m² | m", "dB | deg", "N | W | -".
- **Rounding.** Two significant figures turn 42.2° into "42.0 deg" and 12.4 dB(A) into "12.0 dB(A)".

**Proposed action.**
1. `ValidationTableRow` gets an `in_verdict` flag; the summary counts and takes the worst error over those rows only, and says "+ n shown, not judged" for the rest.
2. A case with gates reports tones through the gate, not rows.
3. The error line states the rule beside the count where the rule is a fraction ("16/19, needs 80 %").
4. Fix the NaN text; give every case an error size or the words "no error size (count only)".
5. Units from the case's own definition; a ratio is written "ratio", an absolute difference of a loss factor "(loss factor)".
6. Round to one decimal, not two significant figures.

**Rule that applies.** The numbers in the CSV change (40/61 becomes 13/26 and so on) with no verdict changing. The change is recorded as a display correction with before and after for every row that moves.

**Not done yet.** Nothing changed.

---

## ISSUE-019: There is no single current statement of why each case is not met; the three that exist disagree

**Status:** closed 2026-11-11 by Phase 145 (`COMPLETED_PHASES.md` §8ci; `phase145_summary_writer.md`, `phase145_independence_records.md`). Recorded 2026-11-09. Documentation. No verdict changes. Solution: Phases 135 and 145.

**Summary.** The cause of a not-met case is written in §2.14 (2026-10-24, amended four times), in `history/reports/phase118_full_input_misses.md` (points from the 2026-10-30 snapshot) and inside each case's "Recorded outcome". They differ, and four current not-met cases are in none of the tables.

**Evidence.**
- **Missing.** `CR172428_DB_PRINTED_FORM_VS_PAIN`, `CR172428_DBA_PRINTED_FORM_VS_PAIN`, `CR172428_DB_VS_MEAS`, `CR172428_DBA_VS_MEAS` (Phase 124, 2026-11-04) have no cause class anywhere. §2.14 has no row for CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN, CR172428_MERLIN_STRUCT_MODES_VS_PAIN or CR172428_APPB_CABIN_ETA_VS_PAIN.
- **No longer verdict cases but still listed.** §2.14 lists 14 cases that Phase 118a took off the map (T1, T2_EQ19, CR158919_CIRC_PHASE_VS_MEAS and others) and seven that Phase 82 made information.
- **Contradictions.** `CR3813_FIGE22_HF_NR_VS_PAIN`: class N in §2.14, class M in the Phase 118 table. `CR3813_FIGE14_CABIN_LOSS_VS_PAIN`: "I (probable)" in §2.14 and in the Phase 118 table, whose own note says the one test of that cause was "Not supported" (6/18 against 7/18 with NASA's per-band PF-105 table); the case text says "attributed to model fidelity (method)". So CR3813_FIGE14_CABIN_LOSS_VS_PAIN has three stated causes and the only tested one was refuted.
- **A class that cannot be the cause.** For a case compared with NASA's printed prediction, class M ("PAIN's method as printed") explains a miss against measurement, not a difference between this code and NASA's program running the same method. `TP1964_NR_VS_NASA_PRED`, `TP1964_NR_CHANGEOVER_VS_NASA_PRED` and `CR3813_FIGE22_HF_NR_VS_PAIN` carry M (ISSUE-022).
- **"Untested cause: none" in every row** of the Phase 118 table, while ISSUE-017 shows four rows whose cause is known and three (ISSUE-022, ISSUE-023) whose cause is not.

**Proposed action.**
1. One `cause` record per not-met case, in the case data: class, one sentence, the phases that tested it, what is left. Written once in Phase 135 from the existing record, each sentence citing its report.
2. Two more causes beside the five on record: *old program form* (judged on a program form that is not the shipped default, ISSUE-017) and *unexplained* (no documented cause survives its test). "Unexplained" is honest where "method" or "input, probable" is not.
3. The "why not met" table of the short validation page (ISSUE-016) is generated from these records, with the chart. §2.14 becomes history.
4. A test that fails if a not-met case has no `cause` record.

**Proposed causes for the 27, from the record (to be checked in Phase 135, not adopted here).**

| Cause | Cases |
|---|---|
| Old program form | CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN, CR172428_DB_PRINTED_FORM_VS_PAIN, CR172428_DBA_PRINTED_FORM_VS_PAIN, CR172428_APPB_CABIN_ETA_VS_PAIN |
| PAIN's method misses the measurement (NASA's own printout misses the same way) | E22_BR, CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS (N and M on record), TP2444_PROP_NR_VS_MEAS, NR_PROP_TP2444_BR, CR172428_LEVELS_VS_MEAS, CR172428_DB_VS_MEAS, CR172428_DBA_VS_MEAS, TP1964_NR_VS_MEAS, TP1964_NR_CHANGEOVER_VS_MEAS |
| Approximation in this recreation | TN1546_SECTION_POLARS_VS_MEAS, NACA996_THRUST_TORQUE_VS_MEAS, NACA996_P12_PHASE_VS_MEAS, NR_PROP_TP2444_PF |
| NASA's printout or the measurement, not explained by the documents | CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN, CR172428_APPB_WALL_ETA_VS_PAIN, PEREIRA_FIG8_DIRECTIVITY_VS_MEAS, PEREIRA_FIG9_HARMONICS_VS_MEAS |
| Reference data | CR172428_MERLIN_STRUCT_MODES_VS_PAIN (ISSUE-024), CR3813_FIGE12_BLOCKED_SPL_VS_PAIN (ISSUE-007) |
| Unexplained | CR3813_FIGE14_CABIN_LOSS_VS_PAIN, TP1964_NR_VS_NASA_PRED, TP1964_NR_CHANGEOVER_VS_NASA_PRED, CR3813_FIGE22_HF_NR_VS_PAIN |

**Not done yet.** No cause record has been written.

**Decision (author, 2026-11-09).** Yes to the two new causes, with plain names and no letters. The names used from here on: *old program form*; *PAIN's method misses the measurement*; *approximation in this recreation*; *reference data*; *NASA's printout or the measurement, not explained by the documents*; *unexplained (no documented cause survived its test)*. The letter classes in the tables above are kept only as the record's existing labels.

---

## ISSUE-018: 27 not-met rows are about 14 separate comparisons; variants and sums of one comparison each count as a case

**Status:** closed 2026-11-11 by Phases 145 and 146: one family per comparison, 20 cases with a verdict and 20 independent comparisons. Phase 145d done 2026-11-11: families and parents in `CASE_FAMILIES`. Recorded 2026-11-09. Presentation only. No verdict changes. Solution: Phases 145 and 146.

**Summary.** The chart and §0 count every registered variant as its own case. A reader sees 16 not-met rows in "Validation comparisons" and takes them for 16 failures.

**Evidence (families among the 27 not-met cases).**

| Family | Cases | What they share |
|---|---|---|
| CR-172428 interior tones | CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN, CR172428_DB_PRINTED_FORM_VS_PAIN, CR172428_DBA_PRINTED_FORM_VS_PAIN | the dB and dB(A) cases are energy sums of CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN's nine levels (`_run_r172428_dba` on `_r172428_levels`) |
| The same against measurement | CR172428_LEVELS_VS_MEAS, CR172428_DB_VS_MEAS, CR172428_DBA_VS_MEAS | sums of CR172428_LEVELS_VS_MEAS's nine levels |
| TP-1964 bare cylinder | TP1964_NR_VS_MEAS, TP1964_NR_VS_NASA_PRED, TP1964_NR_CHANGEOVER_VS_MEAS, TP1964_NR_CHANGEOVER_VS_NASA_PRED | one computation, with and without the changeover, each against the measured curve and NASA's curve of Fig. 8 |
| TP-2444 propeller-noise NR | TP2444_PROP_NR_VS_MEAS, NR_PROP_TP2444_PF, NR_PROP_TP2444_BR | one measured NR; three models (PAIN as printed; two additions that are not PAIN) |
| Fig. E-22 high-frequency NR | CR3813_FIGE22_HF_NR_VS_PAIN, E22_BR, CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS (its E-22 part) | Eqs. (19)–(23) on the E-21 inputs |
| Pereira levels | PEREIRA_FIG8_DIRECTIVITY_VS_MEAS, PEREIRA_FIG9_HARMONICS_VS_MEAS | Phase 74: Fig. 9 equals Fig. 8 within 0.1 dB at the shared angles; both miss H2 at φ = 20° by +3.7 dB |
| Source loads | TN1546_SECTION_POLARS_VS_MEAS, NACA996_THRUST_TORQUE_VS_MEAS | §2.14 gives one cause for both |

Single cases: NACA996_P12_PHASE_VS_MEAS, CR3813_FIGE12_BLOCKED_SPL_VS_PAIN, CR172428_CABIN_MODES_3_AIRCRAFT_VS_PAIN, CR172428_MERLIN_STRUCT_MODES_VS_PAIN, CR3813_FIGE14_CABIN_LOSS_VS_PAIN, CR172428_APPB_WALL_ETA_VS_PAIN, CR172428_APPB_CABIN_ETA_VS_PAIN.

**Proposed action.**
1. A `family` field per case and a `derived_from` field where one case is computed from another's output.
2. The chart draws a family as one group with its members inside it. §0 states both counts: cases and independent comparisons.
3. A derived case (a sum, a re-run against a second curve) is drawn smaller, so the eye counts the parents.
4. No case is removed and no verdict is merged.

**Not done yet.** No field has been added. The family list above is from the case texts and needs your check.

**Note (2026-11-09).** The chart rule of ISSUE-015 removes several of these rows before any grouping: the two `_CODE` sums, the TP-2444 family and the sound-bridge variants. The family list is redone on what remains (Phase 145d).

---

## ISSUE-017: Four not-met verdicts are on a program form the code no longer runs by default; the default form reproduces the same NASA printouts

**Status:** closed 2026-11-10 by Phase 136 (`COMPLETED_PHASES.md` §8bz): the case is a diagnostic on the old program form, its title names the form, and its reason names the shipped-form cases; the shipped form's held-out test of all its parts is ISSUE-034. Was: open. Recorded 2026-11-09. Labelling and classification. No verdict, criterion or recorded result changes. Solution: Phase 136. Corrects the premise of ISSUE-014.

**Summary.** `CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN` (5/9), `CR172428_DB_PRINTED_FORM_VS_PAIN` (0/3), `CR172428_DBA_PRINTED_FORM_VS_PAIN` (0/3) and `CR172428_APPB_CABIN_ETA_VS_PAIN` (12/46) are judged on the form each was first registered with. That form was replaced as the default by Phases 93, 96 and 100 because NASA's printouts showed the CR-172428 program ran differently. On the chart they read as "the code does not reproduce NASA's PAIN". The record says the opposite for the code as it ships. These four are a seventh of the 27 not-met cases, and two of the four cases with 0 points.

**Evidence.**

| Not-met case (form it is judged on) | Same printout, code as it ships (post-hoc, no verdict) | Held-out check of the shipped form |
|---|---|---|
| `CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN` 5/9, max 13.0 dB (CR-3813 tone sum: q = 0 coupled, η_n at the mode frequency) | `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` 9/9, largest 1.19 dB | `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` **met** 9/9, largest 1.73 dB (Table 12, η_T = 2.0; criterion fixed before the run) |
| `CR172428_DB_PRINTED_FORM_VS_PAIN` 0/3, max 13.0 dB | within 0.7 dB at all 3 rpm | none for the sums |
| `CR172428_DBA_PRINTED_FORM_VS_PAIN` 0/3, max 12.4 dB(A) | within 0.9 dB(A) at all 3 rpm | none for the sums |
| `CR172428_APPB_CABIN_ETA_VS_PAIN` 12/46 (η_n at the mode's own frequency) | `CR172428_APPB_CABIN_ETA_BAND_RULE_VS_PAIN` 46/46 within 10 %, 43/46 within 2 % (band-centre rule) | `CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN` **met** 3/3; `CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN` **met** 3/3 |

- §2.25: "CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN keeps CR-3813's tone sum and its not-met verdict."
- The shipped form cannot take over the verdict on the same printouts: it was read from them (Phase 92), which is why its results are post-hoc. That part of the record is right.
- `CR172428_DBA_VS_MEAS` and `CR172428_DB_VS_MEAS` already run the default form (their case text says so), so the `_CODE` and `_EXP` twins do not run the same code.

**Why it matters.** The question the chart is read for is "does this code work like PAIN?". For the cabin chain on the test article the held-out answer is yes (`CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN`). The four rows above answer a different question: "does CR-3813's printed form reproduce CR-172428's printout?" The answer to that is no, and it is a finding about NASA's two documents.

**Proposed action.**
1. Add a `form` field to these four cases ("CR-3813 printed form; not the shipped default") and show it on the chart row and in the title.
2. Show each with its pair: the default-form result beside it, labelled post-hoc, and the held-out case that tests the default form.
3. Decision for the author, by kind and dated: does a case that runs a superseded program form stay a verdict case, or is it a diagnostic (the Phase 86 kind: "a re-run with one program form changed")? All four are not met, so no met case is lost either way. Proposed: they stay on the chart with the `form` label; the verdict is true for what it tests.
4. Look for one more NASA printout the default form has not been set against, so the sums have a held-out check too. Candidates on record: flight run 10's printed levels (CR172428_MERLIN_FLIGHT10_H2_TO_H4_VS_PAIN is post-hoc after Phases 104 and 108, so no longer clean); CR-172428's other aircraft, if a complete run is printed. If none exists, say so.

**Not done yet.** No label has been added.

**Decision (author, 2026-11-09).** "if there isnt a weight on the validity of the tool should it still be on the coverage map": no. The four old-form cases leave the coverage chart and are kept as diagnostics with their results. The chart shows the cases that test the shipped form (CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN, CR172428_P85_CABIN_ETA_ETAT2_VS_PAIN, CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN). Step 3 above is closed; steps 1 and 2 apply to the diagnostics list.

---

## ISSUE-016: VALIDATION_GUIDELINE.md is 4,566 lines and mixes four jobs; rebuild it around the coverage chart

**Status:** closed 2026-11-11 by Phase 148 (`COMPLETED_PHASES.md` §8cl): `VALIDATION.md` (status page), `CASE_RECORDS.md` (case records), `VALIDATION_HISTORY.md` (phase notes); the guideline keeps the criteria. Recorded 2026-11-09. Raised by the user ("i dont like my validation guideline either its lengthy and ive only been looking at the coverage map"). Documentation only. No verdict, criterion or recorded result changes. Solution: Phase 148.

**Summary.** One file is the generated status page, the pre-registered criteria, the machine-readable case records the GUI parses, and a diary of phases. The part that is read (the chart and its table) is 50 lines of it.

**Evidence.**

| Part | Lines | What it is |
|---|---|---|
| §0 status (generated) | 3–293 | the chart, the chain table, the not-met table; also the block map and eight per-group tables that repeat the same rows (ISSUE-015) |
| §1 – §2.12 | 295–947 | validity classes, sources, the criteria as pre-registered (dated; must not change) |
| §2.13 case records | 948–4024 | 154 cases × about 18 lines, parsed by `src/validation_map.jl`; two thirds of the file |
| §2.14 – §2.56 | 4025–4490 | one section per phase from 62 to 134; the same phases are in COMPLETED_PHASES.md |
| §3 – §7 | 4491–4566 | definitions, runner notes, references |

- **The diary is out of order and out of date.** After §2.49 the sections run §2.56, 2.55, 2.54, 2.53, 2.52, 2.51, 2.50. §2.14 is headed "every case that is not met, and why (2026-10-24)" and carries four later amendments in one paragraph ("Superseded", "Rerun", "Amended", then "The text that follows is the 2026-10-24 statement"). The case totals differ by section: "41 cases: 8 met, 33 not met" (§2.19), "48" (§2.23), "37 cases: 14 met, 23 not met" (§2.40); §0 has 43 (16 met, 27 not met).
- **Stale numbers outside the generated part.** §1.1 gives `CR178004_C695A_CABIN_DBA_VS_MEAS` as "0/36 within ±3.5 dB"; the record since Phase 123 is 35/36 (`case_error_summary.csv`, 2026-11-04).
- **Case records hold their own history.** A "Recorded outcome" field can hold four dated results in one paragraph (CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN: 3/9, 4/9, 5/9; CR172428_APPB_CABIN_ETA_VS_PAIN: 11/46, 16/46, 12/46). The current value has to be found by reading to the end.
- **Headings.** "## 2.13" to "## 2.56" are level-2 headings under "## 2."; the file's outline does not nest.

**Proposed action.** Four files, each with one job; no fact kept in two places.
1. **`VALIDATION.md` (new, generated, about 200 lines).** The chart, one row per verdict case (title, span, compared with, verdict, points, cause class), the not-met table with a one-line cause each (ISSUE-019). This is the page to read.
2. **Case records as data.** One record per case in a data file (`data/validation/cases.toml` or one file per chain stage), read by the GUI in place of the Markdown parse. Fields as today plus `figure`, `family`, `form`, `first_run`, `cause` (ISSUES 010, 017, 018, 019, 021). "Recorded outcome" becomes `current` (one result, dated) and `history` (a list).
3. **`CRITERIA.md`.** §1 to §2.12 unchanged in wording, with every criterion's date. Append-only.
4. **History.** §2.14 to §2.56 are checked against COMPLETED_PHASES.md section by section; what is missing there is moved, the rest is deleted from the guideline.

**Rules that apply.**
- Step 2 moves text that the GUI and the site parse. It is a code change: the same 154 cases must load before and after, with the same verdicts and counts (`case_error_summary.csv` unchanged byte for byte apart from its date line).
- No criterion text or date changes in the move. A diff of the criteria before and after must be empty.
- CLAUDE.md names VALIDATION_GUIDELINE.md in its update list. The new list is yours to approve before any file is split.

**Open questions.**
- Keep the name `VALIDATION_GUIDELINE.md` for the criteria file, so old references still resolve? Proposed: yes; the short page takes the new name.
- TOML or YAML for the records? Proposed: TOML (Julia reads it without a new package; Cabin_Noise's `cases.yaml` is a separate project).

**Not done yet.** No file has been split.

**Decision (author, 2026-11-09).** The short page must be one a reader can find things on: mostly the chart and tables, little text, and no letter codes ("like i said i dont like abbreviations but yes there needs to be an accessible page not filled with text that makes it easier for the reader to find").

---

## ISSUE-015: Retire the block validation map; the chain coverage chart is the view that is used

**Status:** closed 2026-11-11 by Phase 147 (`COMPLETED_PHASES.md` §8ck): the map tab and §0's map are gone; the block records remain only as figure folders and the case order. Recorded 2026-11-09. Raised by the user ("i also dont see the point in using the validation map anymore"; "ive only been looking at the coverage map"). Presentation only. No verdict, criterion or recorded result changes. No code changed. Solution: Phase 147.

**Summary.** The project draws the same 43 verdict cases twice: on the block validation map (§0's Mermaid flowchart, the GUI's Validation map tab) and on the chain coverage chart (Phase 134, the GUI's Coverage tab). Only the chart is read. The map costs code, tests and document text on every change, and it misplaces cases.

**Evidence.**
- **It misplaces cases.** `TP1964_NR_VS_NASA_PRED` sits in the block "vs measurement" (`**Map / block:** total / P_MEAS`) and is compared with NASA's printed prediction; §0's not-met table repeats "vs measurement" for it. `CR172428_APPB_WALL_ETA_PAIRS_VS_PAIN` sits in "Coupling / Eq. 8" (group PAIN main) with the chain span Damping and trim → Damping and trim. A block has one place for a case; a case spans several stages.
- **Most of it is empty.** 16 of the 28 blocks hold no case with a verdict and are drawn grey (§0, `class … none`).
- **What it costs.** `src/validation_map.jl`: `MapBlock`, `ValidationMap`, `validation_map_json`, `map_block_info_json` and the layout code from line 521 to the end (cell sizes, group rectangles, the disjoint check), about a third of its 639 lines. `gui/main.qml`: the Validation map page (from line 1133) and its helpers (from line 222). §2.13: the `### Map:` and 28 `#### Block:` records (lines 952–1212) and a `**Map / block:**` line in each of 154 cases. `test/unit/test_validation_map.jl`, both smoke scripts, and the map text in README, METHODOLOGY, flowchart and WALKTHROUGH.
- **What depends on it.** `site/build_site.jl` builds each stage's diagram from the blocks' `Position` / `Feeds` / `Group` fields (lines 247–300) and lists cases in map order. `on_validation_map` is the test for "has a verdict" used by the scoreboard, the site and `NO_VERDICT_CASES.md`. The case parser (`CaseInfo`, `**Chain span:**`, `**Compared with:**`) lives in the same file and is what the chart reads.

**Proposed action.**
1. Remove the Validation map tab and §0's Mermaid map and per-group tables. §0 keeps the chart, the chain table and the not-met table.
2. Keep the case parser and the coverage code. Rename `on_validation_map` to `has_verdict` (same rule, same result).
3. Replace the `Block` column of the not-met table with `Chain span` and `Compared with`, which the chart already uses.
4. The website groups its cards by the nine chain stages instead of map groups; each stage's diagram is drawn from the stage list.
5. Delete the `### Map:` / `#### Block:` records and the `**Map / block:**` field once nothing reads them. The parser test changes from "every block exists" to "every case has a span and a reference".

**Open questions.**
- Does the same apply to Cabin_Noise's map (`cabin_noise/gui/validation_map.py`, `data/validation/map.yaml`, `tests/test_validation_map.py`)? Proposed: ask first; this issue is PAIN only.
- The Validation tab orders its case list by map order today. Proposed: order by chain span, then by figure (ISSUE-010).

**Not done yet.** Nothing has been removed.

**Decisions (author, 2026-11-09).** PAIN only; Cabin_Noise keeps its map for now. The coverage chart gets a rule, applied to all 43 cases (Phase 135f): a case is on the chart only if it weighs on the validity of the tool as shipped, meaning it runs the shipped code, every input is printed or measured, and it is compared with a measurement or with NASA's program output.

---

## ISSUE-014: CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN is not met (5/9 within ±3 dB of NASA's printed prediction): find the cause in PAIN's code

**Status:** closed 2026-11-10 by Phase 136 (`COMPLETED_PHASES.md` §8bz): the case is a diagnostic on the old program form, its title names the form, and its reason names the shipped-form cases; the shipped form's held-out test of all its parts is ISSUE-034. Was: open. Recorded 2026-11-09. Investigation only. No criterion, tolerance, reference data, recorded result or verdict changes. No code changed until a cause is found and its fix is dated and reviewed.

**Problem.** CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN runs PAIN's cabin chain on NASA's own printed CR-172428 inputs (App. B blocked field, Table 6, App. B trim) and compares the nine interior tone levels (3000/4000/5000 rpm, H1–H3) with NASA's printed predictions. The criterion, fixed 2026-10-23 before any run, is ±3 dB at ≥ 7 of 9 points. The current record is 5/9 within tolerance, max |err| 13.0 dB, median 2.8 dB (`docs/validation_reports/case_error_summary.csv` line 118). The case is not met. Because the inputs are NASA's own, a miss here is a code miss, not an input miss. The gap is large (up to 13 dB at a point) and the case should be explained, not just recorded.

**How the record got here (read before investigating).**
- First run (2026-10-23): **3/9**. Ours − NASA: 3000 rpm +5.0 / +2.8 / +1.1; 4000 rpm +8.6 / −3.5 / +2.6; 5000 rpm +3.1 / +7.6 / +3.5 dB (`docs/VALIDATION_GUIDELINE.md`, Case: CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN).
- Phase 44f (2026-10-23, Eq. (52) floor-term sign): **4/9**. Recorded as post-hoc. Chosen after seeing the nine points, so it is a knock-on, not a pass.
- Phase 106 (2026-10-30, 2-D cabin-mode part at 341 m/s): **5/9**. Recorded as post-hoc. Also found while looking at the same case.
- So the current 5/9 is the result after two post-hoc code changes. Neither is a verdict change. Both moved the same nine points that the case judges, and they are not independent checks.
- Tried and not adopted: q = 0 excluded (Phases 88, 92; Q22: would give 8/9, diagnostic only, no documentary basis); 300 structural modes (`R172428_CODE_DECK`, 4/9); per-mode η_n (`R172428_CODE_ETAN`, 5/9, not adopted); band-centre η_n (Phase 96); the default form (`CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN`, 9/9, but it is post-hoc and the form was inferred from a different case).

**Evidence that points at the code, not the inputs.**
- The inputs are NASA's printed values, so every input-side change was already tested (`docs/history/reports/phase118_full_input_misses.md`: CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN judged on the fixed CR-3813 tone form, no input miss found).
- The misses are not one sign or one band. H1 at 3000 and 5000 rpm and H3 at 4000 rpm are the largest; the 4000 rpm H2/H3 agree within 2 dB after the Phase 44f change.
- The largest single contributor is the (0,1) × mode 8 pair at H1, which is an open item (Q22) with no documentary explanation (`docs/history/COMPLETED_PHASES.md` Q22).

**Affected cases.**
- CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN (the case in question; not met, 5/9).
- Cases that share its chain and inputs and would move with it: R172428_CODE_DECK, R172428_CODE_ETAN, CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN, R172428_CODE_Q0 (diagnostics), CR172428_DB_PRINTED_FORM_VS_PAIN and CR172428_DBA_PRINTED_FORM_VS_PAIN (not met, 0/3 each, dB and dB(A) sums of the same levels), CR172428_LEVELS_VS_MEAS (not met, 5/9), CR172428_APPB_WALL_ETA_VS_PAIN (not met, 17/32; the η_r′ part of the chain).

**Investigation plan.**
1. **Localise by stage.** For each of the nine points, split the chain into its stages (blocked field, modal coupling per mode, modal radiation/transmission into the cabin, tone sum) and compare each stage with the matching stage in NASA's App. B tables where NASA prints them (App. B p. 206 and the per-mode pair tables `appB_contributors_*rpm.csv`). The first stage whose value departs from NASA's printed value is the candidate cause. Use only the printed NASA values; do not tune to the nine final levels.
2. **Test the candidate on a different reference, not on the nine points.** Any cause found must be checked on a held-out printed quantity: the per-mode pair values at 5000 rpm (already used as held out in Phase 44f, state which points are used) or the Table 12 / E-series cases in `docs/history/reports/phase94_table12_eta_T2.md`. The pass criterion for that check is written and dated before the run.
3. **Record every hypothesis, including those that fail.** Each one gets a row: what is changed, the criterion date, the result on the held-out check, and whether it is post-hoc. Do not change the CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN criterion (±3 dB, ≥ 7/9) to make a result pass.
4. **Check for a documentary basis.** For any change to a formula or sign, cite the equation in CR-3813 or CR-172428 that supports it (the Q22 review found CR-3813 Eq. (57) and CR-159363 Eq. 25 both give f₀M = 2/(Mπ) ≠ 0, so the documents do not yet explain NASA's q = 0 output). A change without a documentary basis is a candidate only.

**Rules that apply.**
- Pass criteria are fixed and dated before the comparison. A value chosen after seeing the CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN result makes that result post-hoc.
- A change that moves CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN's nine points is not a validation of CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN. It needs a held-out check (step 2).
- A physics change needs its intended physical effect shown, and the affected cases listed above re-run and reported.
- Documentation changes follow the PAIN document list in CLAUDE.md. Code changes need `julia --project=. -e "using Pkg; Pkg.test()"` from `PAIN_Program\PAIN.jl` (affected testsets).

**Open questions.**
- Is the 5/9 count (after the post-hoc knock-ons) to be the recorded verdict, or should the record show the first-run 3/9 as the pre-registered result? Proposed: keep 5/9 as the current recorded verdict with its post-hoc label; the investigation does not change it.
- Is the (0,1) × mode 8 H1 pair the cause, or a symptom? Proposed: decide after step 1 with the stage comparison.

**Not done yet.** No stage comparison has been run and no hypothesis has been tested under this ticket.

**Correction and solution (2026-11-09) → Phase 136.** The cause of this not-met is on record, and it is not an unexplained code miss; see ISSUE-017.
- CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN is judged on the CR-3813 tone form (q = 0 cabin modes coupled, η_n at each mode's own frequency). NASA's CR-172428 program did not run that form. `CR172428_APPB_LEVELS_SHIPPED_FORM_VS_PAIN` is not "tried and not adopted": Phases 93 and 96 made it the code's default. It reproduces the nine points at 9/9, largest 1.19 dB, post-hoc because the form was read from these printouts.
- The form was then tested on a NASA run no phase had used (Table 12, η_T = 2.0): `CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN` met 9/9, largest 1.73 dB, criterion fixed before the run.
- So the stage localisation of this ticket has an answer already for the frozen form (the q = 0 pairs and η_n). What is left to do is presentation (ISSUE-017) and, if wanted, one more held-out NASA printout for the default form.
- **Open questions.** Keep 5/9 with its post-hoc label. The (0,1) × mode 8 pair at H1 is consistent with the q = 0 finding of Phase 92 (q = 0 cabin modes carry 70–92 % of three tones and NASA lists none); Phase 136 states this pair's share with q = 0 on and off, from the existing `R172428_PAIRS` output.

**Decision (author, 2026-11-09).** See ISSUE-017: CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN leaves the coverage chart.

---

## ISSUE-013: Validation case names and document abbreviations are not explained where they are used (T1, T2, T1_MEAS_DAMPING, T2_EQ19 and similar)

**Status:** closed 2026-11-11 by Phase 146 (`COMPLETED_PHASES.md` §8cj; `phase146_plain_titles.md`). Recorded 2026-11-09. Documentation and labelling only. No verdict, criterion or recorded result changes. No code changed.

**Problem.** Short labels such as `T1`, `T2`, `CR3813_FIGE16_TONES_APPB_FIELD_VS_MEAS`, `T1_MEAS_DAMPING`, `T2_EQ19`, `T2_MEAS_EXT`, `CR3813_FIGE12_BLOCKED_SPL_VS_PAIN`, `NACA996_FIG14_HARMONICS_VS_MEAS` and `CR172428_P85_CABIN_ETA_ETAT2_BAND_RULE_VS_PAIN` are used in the GUI, the validation map, the coverage tab, the case IDs and the documents without a definition at the point of use. The reader has to search `docs/METHODOLOGY.md` and `docs/VALIDATION_GUIDELINE.md` to learn what each one is, and even the author cannot read some of them without searching. For example, `T1` is the whole-chain cabin noise check against measurement, `T2` is the high-frequency (broadband) check, and `T1_MEAS_DAMPING` is `T1` run with measured damping.

**Evidence.**
- `PAIN.jl/src/validation_cases.jl` defines the case IDs; the codes above appear there (`T1`, `T2` seven times each; `T2_EQ19` four times; `T1_MEAS_DAMPING`, `T1_FROM_E12`, `T1_F1A_FILL`, `T2_PRED_BB`, `T2_MEAS_EXT`, `T2_MEAS_EXT_BR`, `T2_EQ19_DECK`).
- `docs/VALIDATION_GUIDELINE.md` and `docs/METHODOLOGY.md` use the same codes in tables and sentences (for example the §2.2.1 `GEXT_BOUND` row says "a variant flips T1, so T1 is not claimable") without giving the expansion where the code first appears.
- The GUI validation map and coverage tab show the case IDs as chip and row labels.
- Prefixes such as `E12`, `E18`, `E21`, `E22`, `R996`, `R172428`, `PER`, `APPB` and `CYL2D` are not expanded in the case list either.

**Wanted.**
1. Every abbreviation used as a case ID, block name or document heading is expanded once, where it first appears in each document, with a one-line meaning (for example "T1 — whole-chain cabin noise against measurement, CR-172428 Table 12 / NASA E-series data"). The source of the expansion is the document section that defines the check.
2. A glossary table (one place only) lists every case-ID prefix and every suffix pattern (`_MEAS_`, `_EQ19`, `_BLOCK`, `_FIG`, `_EXP`, `_CODE`, `_DECK`, `_DB`, `_ETA`), with what each one means and where it is defined. The glossary lives in `docs/METHODOLOGY.md` and is linked from `docs/VALIDATION_GUIDELINE.md`.
3. The GUI shows the one-line meaning next to each case ID on the validation map chip detail and on the coverage tab row tooltip, taken from the case's own §2.13 fields, not a separate list.
4. Case IDs stay unchanged. Only labels and documentation change, so no test, recorded CSV or verdict count moves.
5. **Readable case names.** Every validation case gets a plain-English title (for example `T1` → "Whole cabin noise, full chain, against measurement"; `T1_MEAS_DAMPING` → "Same, with measured cabin damping"; `T2_EQ19` → "High-frequency broadband, Eq. (19) path, against printed NASA result"). The title is shown in the GUI validation map, the coverage tab and the chain chart in place of the bare ID, with the ID in brackets or a tooltip.
6. **Names in the documents.** Each case's §2.13 entry gets the same title as its heading, so the documents and the GUI use one name per case.
7. **Test and file names.** Test testsets and report file names that use an unclear abbreviation are listed with a proposed plain name in the note for this ticket. They are renamed only in a separate step, after the list is agreed, and only with a mapping table from old name to new name so that nothing is lost.

**Proposed approach.**
- Build the glossary from the existing §2.13 `**Source:**` and `**Chain span:**` text first, then check each expansion against the section it cites.
- Expand each abbreviation where it first appears in `METHODOLOGY.md`, `VALIDATION_GUIDELINE.md` and `README.md`.
- Draft the plain titles for all cases with a verdict first (the 43 on the map), then the cases without one. Each title is checked against the case's own criterion text, not written from memory.
- Add a test that fails if a case ID in `validation_cases.jl` has no glossary entry for its prefix, or no title.

**Rules that apply.**
- Expansions and titles must cite the section that defines the check. An expansion or title written from memory is not accepted.
- Case IDs, criteria and recorded results do not change. Titles are labels only. Renaming a case ID or a test file is a separate step with a mapping table; it is not done under this ticket until the user agrees the list.
- Documentation changes are PAIN changes, so the PAIN document list in CLAUDE.md applies (README, flowchart, IMPLEMENTATION_PLAN, METHODOLOGY, VALIDATION_GUIDELINE, COMPLETED_PHASES row).
- GUI label changes need `scripts\smoke\smoke_gui_model.jl` and `scripts\smoke\smoke_qml_load.jl`, and a look at the window.

**Open questions.**
- Should the glossary also cover the Cabin_Noise project's abbreviations, or stay PAIN only? Proposed: PAIN only; Cabin_Noise is a separate project.
- Should the plain titles (wanted 5) replace the ID in the GUI, or sit beside it? Proposed: the title first, the ID in brackets; the ID stays the key everywhere else.
- Which renames of IDs and test names (wanted 7) does the user approve? Proposed: none until the list of proposed names is reviewed.

**Not done yet.** No glossary has been written and no label has changed.

**Answers (2026-11-09) → Phase 146.** PAIN only. Title first, ID in brackets. No case ID is renamed: the IDs are keys in `case_error_summary.csv`, the tests and 90 reports. Titles lose their phase tags ("(44d)", "(124)"), which mean nothing to a reader. Source and test file names are handled in Phase 150 with a mapping table.

---

## ISSUE-012: README treats opening the GUI as optional and carries verbose tab text

**Status:** closed 2026-11-11 by Phases 148 and 149 (`COMPLETED_PHASES.md` §8cl, §8cm). Recorded 2026-11-09. Documentation only. No verdict, criterion or recorded result changes. No code changed.

**Problem.** Opening the GUI is the main way to use PAIN, not an optional step, but `PAIN_Program/README.md` labels it "(optional)" and then repeats long paragraphs about every tab. Those paragraphs are too verbose for a README and duplicate `docs/INPUTS_AND_SETTINGS.md` and `docs/VALIDATION_GUIDELINE.md` §2.13.

**Evidence.**
- `PAIN_Program/README.md` line 12: the table of contents link reads "Open the methodology website (optional)".
- `PAIN_Program/README.md` line 299: "### Step 7 - Open the GUI (optional)", followed by the `run_gui.jl` command at line 302.
- `PAIN_Program/README.md` lines 324–330: four long paragraphs (Run tab, Validation tab, Validation map tab, Cabin modes tab) with field lists, file paths, colour and layout detail, and the phase history of each tab.

**Wanted.**
1. Remove "(optional)" from the GUI step and the table of contents entry, and present the GUI as the way to run PAIN, with the command first.
2. Replace the four long tab paragraphs (lines 324–330) with a short list of what the GUI does and a link to `docs/INPUTS_AND_SETTINGS.md` and `docs/VALIDATION_GUIDELINE.md` §2.13. No phase numbers in the README.
3. The methodology website step (Step 6) is not changed by this ticket unless the user asks for it.

**Proposed approach.**
- Edit `PAIN_Program/README.md` only: the GUI step, the table of contents line, and lines 324–330.
- Check that every link that remains in the README resolves to an existing file.

**Rules that apply.**
- Documentation only. The verdict counts and validation map in the README and VALIDATION_GUIDELINE do not change.
- The README is a PAIN document, so the PAIN document list in CLAUDE.md applies (README, flowchart, IMPLEMENTATION_PLAN, METHODOLOGY, VALIDATION_GUIDELINE, COMPLETED_PHASES row) for the change that is made under this ticket. Only the README text is named here, so the other documents stay as they are unless the change touches them.

**Open questions.**
- Should the Step 6 website step also stop being optional? Proposed: ask the user first; this ticket does not change it.

**Not done yet.** The README has not been edited.

**Answer (2026-11-09) → Phase 149.** The website step stays optional: the site is a read-through that runs nothing, and the GUI is how PAIN is run. The four tab paragraphs go; what replaces them is a five-line list and two links.

---

## ISSUE-011: Cabin mode and structural mode animations cannot be seen in the GUI; import a library animator

**Status:** closed 2026-11-11 by Phase 151 (`COMPLETED_PHASES.md` §8co; `phase151_cabin_animation.md`): the animation plays in the tab, and in a window of its own (GLMakie). Recorded 2026-11-09. Display only. No verdict, criterion or recorded result changes. No code changed.

**Problem.** The cabin mode animations (CYL2D App. C mode shapes on the Cabin modes tab, and the structural mode ψ animated with them) do not play in the GUI, so the user cannot see them. The animation is built as offscreen PNG frames and a GIF under `gui/cache/mode_anim/`, and the tab shows only "Press Refresh to build frames" until Refresh has run. The frames are stepped by a timer in QML, and the playback path has not yet been traced to the point where it fails.

**What is there now.**
- `PAIN.jl/src/gui_model.jl` lines 417–474: the cabin mode run builds `mode_animation_frames` (61-point grid, 4–48 frames), writes a GIF (`cm_gif_path`) and PNG frames (`frames_m<mode>`) to `gui/cache/mode_anim/`.
- `PAIN.jl/gui/main.qml` line 2003: the CYL2D App. C animation note ("Interpolation for drawing only; node values unchanged").
- `PAIN.jl/gui/main.qml` lines 2070 (signature that resets the frames), 2142 ("Press Refresh to build frames") and 2172 ("Structural mode ψ, animated with the frames above (36d / 63)").
- `PAIN.jl/src/PAIN.jl` lines 96–99 export `mode_animation_frames`, `render_mode_animation`, `render_mode_frame_pngs`, `structural_mode_frames`, `render_structural_frame_pngs`.

**Wanted.**
1. The Cabin modes tab plays the cabin mode animation and the structural mode ψ animation in the window, with play, pause and speed controls, without needing the user to open a file in `gui/cache/`.
2. Each frame is drawn from the same interpolated node values as today, so the animation shows the same mode shape. Frame interpolation stays display only.
3. The GIF and PNG export stays available for reports, but it is no longer the way the GUI shows the animation.

**Proposed approach.**
- Import a library animator for the QML side (for example a Qt Quick animation package or an `AnimatedImage` / timeline-driven component) instead of the timer-stepped PNG frames. The library choice is open: pick one, say which, and note its version and licence in the note.
- Feed the animator the frame data the Julia side already builds (`mode_animation_frames`, `structural_mode_frames`), so the Julia numerics are not changed.
- Add a test that fails if the Cabin modes tab has no playable animation for a built mode, and a test that the frame count and node values match `mode_animation_frames`.

**Rules that apply.**
- Display only: no criterion, no verdict, no tuning. The tab label stays "no criterion, no verdict".
- The GUI change needs `scripts\smoke\smoke_gui_model.jl` and `scripts\smoke\smoke_qml_load.jl`, and a look at the window (the animation must be seen moving, not only loaded).
- If the README or `docs/INPUTS_AND_SETTINGS.md` text about the Cabin modes tab changes, the PAIN document list in CLAUDE.md applies.

**Open questions.**
- Which library animator to import (QML-only, or a Julia-side package that writes frames the GUI reads)? Proposed: QML-only, so the Julia side is unchanged.
- Keep the PNG/GIF cache as an export, or remove it? Proposed: keep it as an export only.

**Not done yet.** No library has been imported and no code has changed.

**Trace and solution (2026-11-09) → Phase 151.** Read from the code; the window was not run.
- **How it plays today.** A QML `Timer` (`main.qml`, Cabin modes page) calls `Julia.cabin_modes_step_frame_from_qml(1)` every 40–120 ms. Each call changes `pain.cm_frame_path`, and an `Image` with `asynchronous: true` and `cache: false` loads that PNG from disk. The timer runs only when `pain.cm_playing` is true and a frame path exists, and a frame path exists only after Refresh. Three places can fail: nothing is built until Refresh; the play flag; and an asynchronous disk load per frame, which can show a blank between frames.
- **Answer to "which library".** None needs importing. Qt Quick's own `AnimatedImage` plays the GIF the Julia side already writes (`cm_gif_path`), with `playing`, `paused`, `speed` and `currentFrame`. The Julia numerics and the export are untouched.
- **To check first.** That the Qt build QML.jl ships has the GIF image plugin. If it does not, the fallback is the PNG frames preloaded once into a `Repeater` and shown by index, with no disk load per tick.
- **Also.** Build the frames when the tab is opened, so the first view is not an empty panel.

---

## ISSUE-010: Coverage tab and chart are sorted by chain stage, so cases from one figure are scattered; group them by figure and relation

**Status:** closed 2026-11-11 by Phase 146 (`COMPLETED_PHASES.md` §8cj; `phase146_plain_titles.md`). Recorded 2026-11-09. Presentation only. No verdict, criterion or recorded result changes. No code changed.

**Problem.** To check one figure, the reader has to open many separate cases. The Coverage tab (`PAIN.jl/gui/main.qml`, Coverage page from about line 2193) and the chain coverage chart (`PAIN.jl/src/validation_coverage.jl`) order rows by first stage, last stage, comparison type and then case ID (line 21). Cases from the same source figure end up in different places. R172428 is an example: its EXP, CODE, DECK, DBA, DB and ETA cases are spread across the chart by chain span.

**What is there now.**
- `CaseInfo` (`PAIN.jl/src/validation_map.jl` lines 4–17) holds `source` (free text), `reference` (`:measurement`, `:nasa`, `:verification`), and the chain span. It has no figure field.
- `ValidationCase` has a `FigureRef(document, figure, pdf_page)` (`PAIN.jl/src/validation_cases.jl` line 56), for example `FigureRef("NASA CR-172428", "Table 5 / Table 10", 89)`. Many cases have one, but the coverage code does not use it.
- The coverage colour is set by `Compared with` (`docs/VALIDATION_GUIDELINE.md` §2.13). Purple = NASA's printed prediction, teal = measurement, grey = verification.

**Wanted.**
1. **Group by source figure.** Each row carries its document and figure (for example "CR-172428 Table 5 / Table 10"), and rows are grouped under a header per figure, so one figure's cases sit together.
2. **Group by relation within a figure.** Inside each figure group, order rows by comparison (measurement, NASA's prediction, verification), then by chain span. The colour already shows the relation; the grouping makes the relation readable as well.
3. **Make it readable at a glance.** A toggle in the GUI between "by chain stage" (current) and "by figure". The chart PNG gets a figure-group label at the left of each group.
4. **Tooltip.** The row tooltip shows the figure reference and PDF page, so the reader can find the source without opening the case.

**Proposed approach.**
- Add a `figure` field to `CaseInfo`, read from §2.13 (one new `**Figure:**` line per case, or a parse of the existing `**Source:**` text). Decide which, and say which in the note. The `**Source:**` text is free-form and cannot be relied on for grouping, so a structured line is preferred.
- Extend `coverage_rows` (sort key: figure, reference, span, ID) and `coverage_json` (add `figure`, `pdf_page`) in `validation_coverage.jl`.
- Add the grouping toggle and headers in `main.qml`.
- Add a test that fails if a case with a verdict has no figure field, and a test that the sort is by figure then relation.

**Rules that apply.**
- This changes the presentation of verdicts, not the verdicts. The recorded verdicts and counts are the same before and after.
- Adding the `**Figure:**` line is a §2.13 documentation change. Run `python scripts/md_to_latex.py` afterwards if Cabin_Noise docs change; this is a PAIN change, so the PAIN document list in CLAUDE.md applies (README, flowchart, IMPLEMENTATION_PLAN, METHODOLOGY, VALIDATION_GUIDELINE, COMPLETED_PHASES row).
- The GUI change needs `scripts\smoke\smoke_gui_model.jl` and `scripts\smoke\smoke_qml_load.jl`, and a look at the window.

**Open questions.**
- For cases with more than one figure (for example a case that uses both CR-3813 and CR-172428), should they appear under each figure or under the first one only? Proposed: under each, with the row marked as shared.
- Should verification cases (no figure in the source) form their own "no figure" group? Proposed: yes.

**Not done yet.** No field has been added and no code has changed.

**Answers (2026-11-09) → Phase 146.** A case that uses two figures is listed under its first figure only, with the second in the tooltip; listing it twice would count it twice. Verification cases form one "no source figure" group. The figure is a structured field in the case record (ISSUE-016 moves the records out of Markdown), not a parse of the free `**Source:**` text. Grouping by figure also answers ISSUE-018 (variants of one comparison shown as one group).

---

## ISSUE-009: CR172428_LEVELS_VS_MEAS plot labels and comparison target (NASA points vs measured)

**Status:** closed 2026-11-11 by Phase 145 (`COMPLETED_PHASES.md` §8ci; `phase145_summary_writer.md`, `phase145_independence_records.md`). Recorded 2026-11-09. Labelling and documentation only. The recorded verdict (not met, 5/9 within ±4 dB, max |err| 18.0 dB) is not changed. No code, criterion or recorded result has been changed.

**Figure.** CR-172428 Table 5 with Table 10 (App. B), page 89 in the report. The plot has nine points: 3000, 4000 and 5000 rpm at H1–H3. It shows three series: NASA's printed prediction, the measured space average, and this code.

### What the reader sees
- The error axis reads `computed − reference`. It has no unit and does not say which series is the reference.
- The NASA points look like the comparison target, but the verdict is against the measured points.
- The "this code" points on the EXP plot use a different form from the "this code" points on the CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN plot.

### Evidence
- `PAIN.jl/src/validation_case_iso44.jl`, `_run_r172428_vs` (lines 104–141). For EXP, `q0_coupled = false` and `η_n_band_omega = true` (line 106). CODE uses the CR-3813 tone-sum form.
- The EXP error is computed against `r.measured` (line 111). The NASA series is drawn but not used in the criterion.
- `PAIN.jl/src/validation_case_iso44.jl` lines 296–305: `PlotSpec` has no `error_ylabel`.
- `PAIN.jl/src/validation_plots.jl` lines 9–17: an empty `error_ylabel` with `:absolute` error mode gives the bare label `computed − reference`.
- `docs/VALIDATION_GUIDELINE.md` lines 3377–3390 (CR172428_LEVELS_VS_MEAS): NASA's printed prediction misses the measurement at 3000 rpm H1 (−17.7 dB) and 5000 rpm H1 (−13.8 dB).
- `docs/validation_reports/case_error_summary.csv` lines 118–119: CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN 5/9, max 13.0 dB, med 2.8 dB (vs NASA); CR172428_LEVELS_VS_MEAS 5/9, max 18.0 dB, med 2.1 dB (vs measured).
- The case numbers were not re-run in this ticket.

### Affected cases
- CR172428_LEVELS_VS_MEAS (not met, 5/9), the case in question.
- R172428_EXP_DECK (`PAIN.jl/src/validation_case_iso83.jl`, lines 140–141 and 168–170), same plot pattern on NASA's 300 modes.
- CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN (vs NASA, 5/9): the axis label is shared, so it needs the same fix.

### Proposed changes (labels)
1. Set `error_ylabel` on CR172428_LEVELS_VS_MEAS, R172428_EXP_DECK, CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN and R172428_CODE_DECK to name both series and the unit, for example `this code − measured space average (dB)` and `this code − NASA printed prediction (dB)`.
2. Relabel the measured and NASA series so the reader can tell which one is the criterion. The NASA series is shown for reference.
3. Check the rendered table headers for `ValidationTableRow` (fields `reference` and `computed`). Replace the bare field names with the series names and unit if they show. Not checked in this ticket.
4. Update the CR172428_LEVELS_VS_MEAS entry in `docs/VALIDATION_GUIDELINE.md` (around line 3377) with the labels once they change.

### Open question: is CR172428_LEVELS_VS_MEAS's comparison target the right one?
This is raised as a question. No change is made.
- Proposal A: reclassify CR172428_LEVELS_VS_MEAS's `Compared with` from `measurement` (teal) to `NASA's printed prediction` (purple), since this code is based on NASA. **Not accepted as written.** The criterion is fixed against the measured space average, and the case tests the model against experiment. Changing it after seeing the result is post-hoc. CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN already is the code-on-code test (purple). Also "the same amount" is not established: this code vs NASA is max 13.0 dB; this code vs measurement is max 18.0 dB; NASA vs measurement is given at two points only.
- Proposal B: relabel CR172428_LEVELS_VS_MEAS as "no verdict / limitation" because NASA misses the measurement. **Not accepted as written.** It removes a recorded not-met after seeing it fail, which is post-hoc. "NASA can't keep up" is not shown at all nine points.

### Recommended option
1. Keep CR172428_LEVELS_VS_MEAS as recorded (not met, 5/9). Add a dated limitation note to its text: NASA's printed predictions also miss the measurement at 3000 rpm H1 and 5000 rpm H1.
2. Add a new experimental case, for example `R172428_NASA_EXP`: NASA's printed prediction against the measured space average at the same nine points, with the same ±4 dB criterion. Fix the criterion and its date before the first run, and register it in `data/validation/cases.yaml`. It has a verdict, because it compares with experimental data. It shows how far NASA misses, point by point.
3. Read the results side by side. CR172428_APPB_LEVELS_PRINTED_FORM_VS_PAIN gives this code vs NASA (max 13.0 dB). R172428_NASA_EXP gives NASA vs measured. If NASA misses by about as much as this code, the miss comes from the shared NASA inputs and model, and the limitation goes in the text. If NASA is much closer, the code adds error of its own, and the case says so.
4. Changing the comparison of CR172428_LEVELS_VS_MEAS is not part of this option. It needs a separate dated decision by the project owner.

**Not done yet.** Labels are not changed, the new case is not added, and the difference between the two "this code" forms is not checked numerically.

**Answers and solution (2026-11-09) → Phases 136 and 145.**
- **Labels** (steps 1 to 4): Phase 145. `main.qml` holds no literal "reference" or "computed" header, so the table headers come from the model side; they are traced in that phase.
- **R172428_NASA_EXP should not be a verdict case.** It would test NASA's program against the measurement, which is neither (E) nor (P) for this code. Part of its outcome is also on record already: NASA's printout meets CR172428_DB_VS_MEAS's and CR172428_DBA_VS_MEAS's gates at 1/3, and is 14–18 dB under the measured H1 at 3000 and 5000 rpm (Phase 126). Proposed instead: a generated column "NASA's own printout on the same gate" beside every measurement case for which NASA printed a prediction (ISSUE-026). It shows, case by case, whether a miss is the method's or this code's, and it needs no criterion.

---

## ISSUE-008: CR172428_P68_BLOCKING_VS_PRINTED tests only R1, but the predictions use R2 by default; the R2 curve has no criterion

**Status:** closed 2026-11-11 by Phase 144 (`COMPLETED_PHASES.md` §8ch): `CR172428_P68_BLOCKING_VS_PRINTED` is a unit check of Eq. (43), off the chart; R2 stays information, its default reason is in METHODOLOGY §Blocking. Recorded 2026-11-09. Raised by the user ("why is there an r2 if we only compare against r1, and if it is valid for r1, why use r2 for predictions"). No code, criterion or recorded result has been changed.

**Summary.** `CR172428_P68_BLOCKING_VS_PRINTED` compares Eq. (43) R1 with six narrative ΔL values from CR-172428 p. 68 (tolerance 0.06 dB). The same function also computes R2 (0.8 × F, floored at 1, CR-172428 §5.3.2) and plots it as a reference curve labelled `R2`. Nothing compares R2 with any data. Yet R2 is the default blocking variant for the pipeline and for most chain cases, so the predictions use the one variant the blocking case does not test. The 0.8 factor is therefore untested in the record.

**Answers to the two questions.**
- *Why the `r2` variable:* it is the R2 array from the same loop. It is drawn on the CR172428_P68_BLOCKING_VS_PRINTED plot as information only (`PlotSeries("R2", :reference_curve, …)`); it does not enter the verdict. This is the same pattern as ISSUE-006.
- *Why predictions use R2:* the code default is R2 (`PAIN.jl/src/PAIN.jl` line 241, `blocking::BlockingVariant=R2`; GUI default `R2` in `gui_inputs.jl` line 52). COMPLETED_PHASES.md line 2379 describes R2 as "already the pipeline default". The record does not show a dated decision to switch from R1 to R2, and the only check of Eq. (43) is on R1. So R1 is the verified variant and R2 is the variant used.

**Evidence.**
- `PAIN.jl/src/validation_case_extras.jl` lines 396–397: `r1` and `r2` both computed; lines 404–405: checkpoints compared with R1 only; line 415: R2 plotted.
- `PAIN.jl/src/blocking.jl` lines 10–15: R1 is "original programmed PAIN"; R2 = max(1, 0.8 · F_R1). Lines 41–49: `BLOCKING_P68_CHECKPOINTS` is six points read from the "narrative" text, at γ = 0, 50, 60, 70, 80, 90°.
- `PAIN.jl/src/pain_settings.jl` line 175: `block_r2_scale` (0.8) is a settings field; no case compares it with data.
- Chain cases that run with R2: `validation_cases.jl` lines 252, 294, 350; `validation_case_iso43.jl` lines 104, 327; `validation_case_iso119.jl` lines 33, 39; `validation_case_extras.jl` line 1381. R1 is used by `CR3813_FIGE12_BLOCKED_SPL_VS_PAIN` (`validation_case_extras.jl` line 44), `validation_case_iso40.jl` line 184 and `validation_case_iso43.jl` line 220.
- Classification: `docs/VALIDATION_GUIDELINE.md` lines 2020–2027 (CR172428_P68_BLOCKING_VS_PRINTED) say "verification", "code-on-code (not an experiment)", "the P68 values are a printed table of that equation, not a test". The same entry is a met verdict on the map (VALIDATION_GUIDELINE.md line 223; `case_error_summary.csv` line 9: 6/6, max |err| 0.056 dB).
- `docs/METHODOLOGY.md` line 823 states "R2 maximum about 4 dB" against the CR172428_P68_BLOCKING_VS_PRINTED V-UNIT row, which does not test R2.

**Affected cases.** CR172428_P68_BLOCKING_VS_PRINTED (R1 met 6/6; R2 information only, no criterion). Every chain case that runs on the default R2 blocking, which inherits an untested 0.8 factor.

**Proposed action.**
1. **Classification.** CLAUDE.md (PAIN rule 2026-10-29, Phase 82) says a check against a property of a printed table is verification, "never a verdict on the validation map". CR172428_P68_BLOCKING_VS_PRINTED is self-described as verification. Either move it to `INFORMATION_ONLY_CASES` (`PAIN.jl/src/validation_cases.jl`) or write down why it meets the (P) test. Changing its verdict needs your approval first.
2. **R2 criterion.** Register a criterion for R2 with data that can test the 0.8 factor, fixed and dated before any comparison. ISSUE-006 proposes `R996_FIG10_FLAT_R2` on the measured Fig. 10 increase; that is one candidate. Without a registered criterion, R2 stays information.
3. **Default.** Decide, in writing with a date, whether predictions should use R1 (the verified variant) or R2 (the revised variant, with the 0.8 factor untested). If the default changes, it is a physics change: a separate task, re-run of the chain cases with a post-hoc label, and the affected verdicts re-recorded.
4. **Docs.** Correct `METHODOLOGY.md` line 823 so the R2 figure is labelled as information, and update `VALIDATION_GUIDELINE.md` (CR172428_P68_BLOCKING_VS_PRINTED entry and line 223) to match step 1.

**Not done yet.** No criterion has been registered for R2, the default has not been reviewed, and CR172428_P68_BLOCKING_VS_PRINTED's classification has not been changed.

**Answers and solution (2026-11-09) → Phase 144.**
- **Why predictions use R2.** R2 is CR-172428 §5.3.2's revision, and Phase 93 (§2.25) made "the program NASA ran for CR-172428" the default. Flight run 10's printed field shows the 4 dB of R2 (see ISSUE-006). The decision exists; what is missing is one dated sentence in METHODOLOGY §Blocking that says so.
- **CR172428_P68_BLOCKING_VS_PRINTED's class.** Phase 85 ruled it P (CR-172428 p. 68 printed values) and Phase 134 labelled it "NASA's printed prediction". Its own case text still says "verification … not a test". One of the two has to change, and that is your call: proposed, keep the Phase 85 ruling and correct the case text, because p. 68's values are NASA's statement of what the program gives.
- **Default.** Keep R2. Changing to R1 would undo Phase 93 on the strength of a comparison already seen.

**Decision (author, 2026-11-09).** CR172428_P68_BLOCKING_VS_PRINTED leaves the coverage chart and stays as a unit check: its six values are the equation written out, not program output or a measurement. This reverses the proposal in the paragraph above (to keep the Phase 85 ruling).

---

## ISSUE-007: CR3813_FIGE12_BLOCKED_SPL_VS_PAIN not met (29/31): Eq. (43) R1 is 3.8–4.3 dB above NASA's predicted H3 aft points, and the record gives two different max errors

**Status:** closed 2026-11-11 by Phase 143 (`COMPLETED_PHASES.md` §8cg): one mean curve, one largest error (4.3 dB); k = 11 is a reading error, k = 10 is NASA's drawn line, not explained by the documents (`phase143_e12_h3_aft.md`). The case carries no verdict since Phase 135f. Recorded 2026-11-09.

**Summary.** `CR3813_FIGE12_BLOCKED_SPL_VS_PAIN` compares Eq. (43) R1 on ANOPP Table 8 (ℓ = 1 free field) plus ΔL, at the grid points of the test cylinder, against NASA's digitized predicted Fig. E-12 blocked SPL. 29 of 31 points are within δ_dig + 0.5 = 3.41 dB. The two failures are both on the H3 panel, aft of the plane of rotation: X3/D = −0.233 (k = 10, +4.3 dB) and X3/D = −0.349 (k = 11, +3.8 dB). In both, Eq. (43) predicts more blocked level than NASA's predicted curve shows. The cause is not established.

**Evidence.**
- `PAIN.jl/src/validation_case_extras.jl` lines 34–93 (`_run_e12_block`): ΔL from `delta_L_blocking_dB(…; variant=R1)` at ℓ = 1 grid points; reference is `e12_predicted_A.csv` only (line 36); `tol = 3.41` fixed in code (line 55); verdict `:met` only if all 31 points pass (line 89).
- `docs/history/reports/e12_blocking.md` lines 7 and 16–17: report says the digitized curves are "the mean of two passes", but the code reads pass A only. δ_dig (predicted) = 2.91 dB at H2. The E-11 digitization gate (≤ 1.0 dB) is **not met**; the criterion was kept and the larger δ_dig reported.
- Same report, lines 55 and 45–48: "29 of 31 within 3.41 dB; largest |difference| 4.3 dB", with the two H3 aft failures at +4.3 and +3.8 dB. All other points are within +2.1 dB.
- `docs/history/reports/e12_a3b_linefit.md` (diagnostic, 2026-10-28, no criterion): NASA's E-12 − E-11 step at H1/H2 matches ΔL within about ±1.5 dB. At H3 k10 the pixel-read step is 2.3 dB against ΔL = 5.98 dB, and the pixel residual is +4.9 dB (the largest in that table). H3 k11 is not in the A3b table.
- `docs/VALIDATION_GUIDELINE.md` line 4042 (class): CR3813_FIGE12_BLOCKED_SPL_VS_PAIN (29/31) is classed **I, N**. Re-classed 2026-10-28: the fore/aft pattern is read as by-eye digitization of steep slopes (I), but H3 k10 "is not explained by the documents" (N).
- Measured curve (V-EXP, no pass mark): Eq. (43) on the digitized E-11 line is 5–7 dB above the measured E-12 circles at H1, and 1–7 dB overall (`e12_blocking.md` lines 57–79). NASA reports predicted minus measured of 0–5 dB near the plane of rotation.
- **Number conflict:** `docs/validation_reports/case_error_summary.csv` line 10 and `VALIDATION_GUIDELINE.md` lines 192 and 224 give **max |err| 4.0 dB, median 0.99 dB** (csv dated 2026-11-02). `e12_blocking.md` gives max **4.3 dB** (H3 k10). The two cannot both describe the same reference curve; the likely difference is the choice of digitization pass (A only vs mean), which the code and report disagree on.

**Affected cases.** CR3813_FIGE12_BLOCKED_SPL_VS_PAIN (not met 29/31). Other cases that use Eq. (43) are not checked in this ticket.

**Proposed action.**
1. Find out which pass feeds the registry verdict. Either make the code read the mean of A and B as the report says, or correct the report. Any such change is a re-run and must be dated and labelled as a re-run, not a new pass.
2. Reconcile the max error (4.0 vs 4.3 dB) and median from one run; replace the figure in `case_error_summary.csv`, `VALIDATION_GUIDELINE.md` lines 192 and 224, and `e12_blocking.md` with the one value and date.
3. Resolve the H3 k10/k11 aft residual by digitization only: re-read the H3 aft segment from pixels (as A3b did for k10) and add k11 to A3b. Do not change the 3.41 dB tolerance or drop points to make the verdict pass.
4. Record the 3.41 dB tolerance's origin. It is δ_dig + 0.5, and δ_dig comes from the same predicted digitization being compared. State this in the report, and check the 2026-10-20 registration covers it.
5. If the re-read confirms NASA's H3 aft curve has a smaller step than Eq. (43), log it as an Eq. (43) limitation (N) with a dated note. Do not add a term or a correction factor without a new registered case.

**Not done yet.** No re-run has been made, the pass used by the code has not been checked against the report, and the 4.0 / 4.3 dB figures have not been reconciled.

**Answers and solution (2026-11-09) → Phase 143.**
- **Which pass.** There are two implementations. `scripts/run/e12_blocking.jl` compares with the mean of passes A and B (lines 51–60) and writes the report: largest difference 4.3 dB. The case runner `_run_e12_block` (`validation_case_extras.jl` line 57) compares with pass A only and draws pass B: largest difference 4.0 dB. Both give 29/31 at 3.41 dB.
- **Which is the registered one.** The criterion of 2026-10-20 (plan 14a) is the script's text: "Digitized curves are the mean of two passes". The runner departs from it.
- **Fix.** One function for the mean curve, used by the script and the runner; the runner is re-run and dated as a re-run. The count is expected to stay 29/31 but is not assumed. Then steps 3 to 5 as written (re-read the H3 aft segment from pixels in both passes, k = 10 and k = 11).

---

## ISSUE-006: R2 blocking variant needs its own validation case and criterion; the circular wall needs its own criterion

**Status:** closed 2026-11-11 by Phase 144 (`COMPLETED_PHASES.md` §8ch): no case for R2 (run 10's field stays a unit test; the Fig. 10 R2 rows are shown, not judged); the circular wall is information. CR-159668 Fig. 21 prints the fit that Eq. (43) is, and gives no support for R2's 4 dB (`phase144_blocking_r2.md`). Recorded 2026-11-09.

**Summary.** `_run_r996_fig10` in `validation_case_iso90.jl` computes two blocking variants for both walls: R1 (Eq. 43) and R2 (0.8 × Eq. 43, CR-172428 §5.3.2). The only verdict, `NACA996_FIG10_BLOCKING_FLAT_VS_MEAS`, uses R1. R2 is plotted and reported as "information" with no criterion, so it is not validated against the Fig. 10 measurements. The variable named `r2` in that file is this R2 array, not a wall radius. Two gaps follow:
- **R2 needs its own validation case and its own criterion**, registered and dated before any comparison. It is not covered by the R1 verdict.
- **The circular wall (`NACA996_FIG10_BLOCKING_CIRC_VS_MEAS`) needs its own criterion.** Its reason text says it is information because "the circular wall's radius is not stated". The source comment (lines 4–6) says γ on the generator line nearest the hub is the same for any radius, so the radius does not enter the calculation and is not the real constraint.

**Evidence.**
- `PAIN.jl/src/validation_case_iso90.jl` line 33: `g2 = delta_L_blocking_dB(γ; variant=R2)`; line 35 stores it; line 43 plots it as information; line 46 sets the verdict from `g1` (R1) only.
- Lines 4–6: γ, and so F, are the same for the circular wall whatever its radius.
- Line 47: the circular reason string reads "the circular wall's radius is not stated"; line 69 gives "No criterion (the circular wall's radius is not stated)".
- `docs/history/reports/phase90_r996_fig10_blocking.md` line 21 repeats "radius not stated".
- Recorded flat-wall R2 values, information only: 4.03–4.06 dB against the measured 4.56–7.30 dB (`VALIDATION_GUIDELINE.md` line 3677).
- `docs/NO_VERDICT_CASES.md` line 127: `NACA996_FIG10_BLOCKING_CIRC_VS_MEAS`, 1/5 rows within the band (not a pass), max |err| 5.3 dB, median 1.8 dB, no criterion.
- `PAIN.jl/test/runtests.jl` lines 3280–3290: the test runs both cases and checks the flat/circular split; it does not test R2 at either wall.

**Affected cases.** NACA996_FIG10_BLOCKING_FLAT_VS_MEAS (R1 verdict met 5/5; R2 shown as information). NACA996_FIG10_BLOCKING_CIRC_VS_MEAS (information, no criterion).

**Proposed action.**
1. **R2 validation case.** Add a separate case (for example `R996_FIG10_FLAT_R2`) that compares the R2 variant with the measured flat-wall increase at the same five x/D points. Register its criterion, with date and reason, before the comparison is run. Its result is reported on its own; it does not change the R1 verdict.
2. **Circular-wall criterion.** Register a criterion for `NACA996_FIG10_BLOCKING_CIRC_VS_MEAS` (for example Eq. 43 R1 against the measured circular-wall increase), fixed and dated before the comparison. Its γ is the same as the flat wall's, so the case tests Eq. (43) on a second measured data set rather than a new geometry input. Do not use the radius as a reason to withhold it.
3. Correct the circular reason text (`validation_case_iso90.jl` line 47 and line 69) to match the registered criterion. This is a code change and needs its own task.
4. Keep the R2 line on the plot only if it is labelled with its own case ID and criterion once step 1 is done.
5. Update `docs/VALIDATION_GUIDELINE.md` (the NACA996_FIG10_BLOCKING_CIRC_VS_MEAS entry, around line 3683), `docs/history/reports/phase90_r996_fig10_blocking.md` and `docs/NO_VERDICT_CASES.md` when each case gets its criterion and status.

**Not done yet.** No criterion has been registered for R2 or for the circular wall, and the reason text has not been changed.

**Answers and solution (2026-11-09) → Phase 144.**
- **Neither Fig. 10 case can carry a first-run verdict now.** The R2 flat-wall values are on record (4.03–4.06 dB against 4.56–7.30 measured; §2.22: "2 dB under the flat wall"), and so are the circular-wall numbers (1/5, max 5.3 dB). A criterion written today is written after the result. Both cases can be registered with a disclosure, as Phase 124 did, but their outcome is known, so they are recorded as post-hoc, not as a pass or a fail of R2.
- **Where R2 is checked as NASA programmed it.** Phase 104 (§2.33): the six printed H2–H4 field cards of flight run 10 sit 3.9–4.0 dB above the free field, which is R2's maximum (20 log₁₀ 1.6 = 4.08 dB). That is a unit test today. Phase 144 proposes it as the (P) case for R2: PAIN's own printed blocked field against R2 on PAIN's printed free field, criterion fixed before the remaining cards are compared.
- **Circular reason text.** "radius not stated" is replaced by the real reason: Eq. (43) has no curvature term, and the measured circular-wall increase (0.7–4.9 dB) is below both R1 and the flat wall.

**Source found (2026-11-09).** NASA CR-159668 (Magliozzi and Brooks, 1979; D-24): pressure amplitude and phase measured at 21 microphones on a rigid semicylinder beside a model prop-fan, with and without the cylinder; its abstract gives "6 dB at 90 deg incidence decreasing to no effect at grazing incidence". This is very likely the measurement behind Eq. (43) that §2.22 says is "not in hand". If the report tabulates the values, it is a measured test of R1 and R2 on a curved wall that has not been compared with anything here, so a criterion can still be fixed first (Phase 144a). Not downloaded or read.

**Read 2026-11-09: CR-159668, "Pressure Doubling Effects" (report pp. 13–15).** Downloaded to `references/NASA_CR_159668.pdf`.
- The measured doubling is in Table VI and Fig. 21: semicylinder at 0.8 D against the same positions with no cylinder, averaged over ten harmonics and three speeds at each of 21 microphones, against incidence angle.
- The report's own words on it: "There is much scatter in this data", "no clear trend is shown by the data", and "The curve shown in Figure 21 was derived by an exponential curve fit passing through 0 dB at 0 degrees and through 6 dB at 60 degrees."
- The cluster of points beyond 60° is read by the authors as the full 6 dB.

**What follows.** This should not become a validation case: the scatter is as large as the 0 to 6 dB effect, so a verdict on it would be a verdict on the scatter. Its use is as a document: it shows where the shape of the blocking curve comes from (a fit pinned at two points), and it gives no support for a 4 dB maximum; R2 rests on CR-172428 §5.3.2 alone. Phase 144e is changed from a new case to this note.

---

## ISSUE-005: Too many Markdown files; documentation is duplicated and hard to keep in step

**Status:** closed 2026-11-11 by Phases 148 and 149 (`COMPLETED_PHASES.md` §8cl, §8cm). Recorded 2026-11-09. Inventory only; no file has been moved, merged or deleted.

**Summary.** The repository holds a very large number of Markdown files. Many cover the same content, and each code change must update several of them, so the documents drift apart. ISSUE-002 and ISSUE-004 are examples: the same Pereira and Report 996 numbers appear in several files, and they now disagree.

**Evidence.**
- `PAIN_Program`: 138 `.md` files (file search found 138; 38 not listed in the first 100 results). These include one validation report per phase in `docs/validation_reports/` (roughly 100 files named `phaseNN_*.md`), per-phase specs in `docs/specs/`, data-folder READMEs and notes, and `docs/extracted/` text extractions.
- `Cabin_Noise`: 7 `.md` files at the top level and under `references/`, plus LaTeX copies of each in `docs/latex/`. `CLAUDE.md` requires regenerating those copies after every `.md` change.
- Overlapping topics: `docs/METHODOLOGY.md` and `docs/METHODOLOGY_STRUCTURE.md`; `docs/history/COMPLETED_PHASES.md`, `docs/history/IMPLEMENTATION_PLAN.md` and `docs/flowchart.md` all track phase status.
- `CLAUDE.md` (PAIN rules) requires each PAIN code change to update at least `README.md`, `flowchart.md`, `IMPLEMENTATION_PLAN.md`, `METHODOLOGY.md` and `VALIDATION_GUIDELINE.md`, plus the `COMPLETED_PHASES.md` row. That is five or more files per change.
- Recorded results live in the per-phase reports. CLAUDE.md step 4 spot-checks numbers against those reports, so the reports are evidence, not just notes.

**Affected documents.** Whole documentation set in `PAIN_Program/docs/`, `PAIN_Program/docs/validation_reports/`, `PAIN_Program/data/*/`, and `Cabin_Noise/` (including `docs/latex/`).

**Proposed action.**
1. Inventory every `.md` file with its purpose, last update, and what it duplicates.
2. Classify each as keep (single source of truth), merge (fold into a topic doc), archive (keep the recorded result, move to an `archive/` folder with a dated note), or delete (no content unique to it).
3. Keep the per-phase validation reports as the evidence record: archive them, do not delete them, because the verdicts in `VALIDATION_GUIDELINE.md` and `case_error_summary.csv` point to them.
4. Make one file the source for each fact (for example, phase status in one place, linked from the others) so a change updates one file.
5. Shrink the CLAUDE.md update lists to match the files that remain. CLAUDE.md is the project's rule file, so any change to it needs your approval.
6. Regenerate `Cabin_Noise/docs/latex` only after the `.md` set is final.

**Not done yet.** No inventory has been made and no file has been changed. Deleting or moving any validation report needs your confirmation first.

**Solution (2026-11-09) → Phases 148 and 149.** Proposed answers: the per-phase reports stay where they are (`docs/validation_reports/`, 90 files) as the evidence record, so no link breaks; the phase diaries leave VALIDATION_GUIDELINE (ISSUE-016); phase status lives in COMPLETED_PHASES only. The shorter CLAUDE.md update list is drafted in Phase 148 and waits for your approval.

---

## ISSUE-004: Pereira Fig. 7, 8 and 9 verdicts are recorded with three different counts, and the scaled loads inherit the ISSUE-001 problem

**Status:** closed 2026-11-11 by Phases 135 and 141 (`COMPLETED_PHASES.md` §8ce): the counts agree, the titles name the scaled loads, and no unscaled Pereira line is drawn because the computed loads are within 0.7 % and 3.5 % of the measured ones. Recorded 2026-11-09.

**Summary.** The Pereira forward-flight cases (PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS, PEREIRA_FIG8_DIRECTIVITY_VS_MEAS, PEREIRA_FIG9_HARMONICS_VS_MEAS) are reported with different results in different documents. The 23d criterion is frozen, but the recorded counts do not come from one run. The verdict path also uses loads scaled to Pereira's measured Table 3 thrust and torque, which is the same calibration pattern as ISSUE-001.

**Evidence.**
- `docs/history/reports/pereira_forward_flight.md` (re-run 2026-10-28, criterion 23d): H1 within ±1.7 dB **9/9**; H2 within ±3 dB **6/9**; ψ₁(φ)−ψ₁(0°) **not computed** ("Fig.7 fit deferred; levels only", line 13).
- `docs/VALIDATION_GUIDELINE.md` §23d recorded result (line 942): H1 **0/9** FAIL; H2 6/9; `PEREIRA_FIG8_DIRECTIVITY_VS_MEAS` not met (H1 1/7, H2 6/7); `PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS` **not met** (Δψ₁ 2/3 within ±5°).
- `docs/VALIDATION_GUIDELINE.md` registry table (lines 120–122, 188–190) and the verdict table (lines 206–208): `PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS` **met 3/3** (max 3.4°); `PEREIRA_FIG8_DIRECTIVITY_VS_MEAS` not met 10/14; `PEREIRA_FIG9_HARMONICS_VS_MEAS` not met 15/18.
- `docs/history/ISSUES.md` ISSUE-001 table: `PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS/8/9` met 3/3; not met 10/14, 15/18.
- The 23d counts in §23d do not add up to the registry counts: H1 0/9 plus H2 6/9 is 6/18, not 15/18; and PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS cannot be both met 3/3 and not met on Δψ₁ 2/3, since the report says Δψ₁ was not computed.
- Verdict path is **ScaledLoads**: `s_T` 0.99–1.08 (`pereira_forward_flight.md` lines 22–27), scaled so the loads reproduce Table 3 measured T and Q (line 29). This is a scaling to measured loads of the kind described in ISSUE-001.
- Polar variant: the report lists `ncrit9`, `ncrit5` and `xtr005` (lines 22–27, 49–76). It does not say which variant feeds the registry verdict. ISSUE-001 names the N_crit = 8 set as the one used by the Report 996 cases. The SPL spread between variants is about 0.01 dB at H1, so polar choice matters mainly through the loads scale.

**Affected cases.** PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS (met 3/3 in one place, not met in another), PEREIRA_FIG8_DIRECTIVITY_VS_MEAS (10/14 and H1 1/7 / H2 6/7), PEREIRA_FIG9_HARMONICS_VS_MEAS (15/18 and H1 0/9 / H1 9/9 in the report).

**Proposed action.**
1. Re-run PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS, PEREIRA_FIG8_DIRECTIVITY_VS_MEAS and PEREIRA_FIG9_HARMONICS_VS_MEAS from one code state, and record one count per case with its date.
2. Use one source for the recorded verdict; retire the other counts with a dated supersession note. Do not change the 23d tolerances (±1.7 dB, ±3 dB, ±5°).
3. Record which polar variant feeds the registry verdict, and label the ScaledLoads path as "scaled to measured Table 3 T/Q" in the case text.
4. Add an unscaled Pereira replay (loads straight from CCBlade, no `s_T`) with its criterion fixed and dated before it is run, as ISSUE-001 proposes for Report 996.
5. Compute Δψ₁ for Fig. 7 or remove the claim that PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS has a phase verdict.

**Not done yet.** No re-run has been made, and the registry counts have not been reconciled with §23d.

**Answers and solution (2026-11-09) → Phases 135 and 141.**
- **Counts.** The current record agrees with itself: `case_error_summary.csv` (2026-11-02) PEREIRA_FIG9_HARMONICS_VS_MEAS 15/18 is H1 9/9 plus H2 6/9, the figures of `pereira_forward_flight.md` (re-run 2026-10-28); PEREIRA_FIG8_DIRECTIVITY_VS_MEAS 10/14 is H1 6/7 plus H2 4/7 (§2.14, Phase 76); PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS 3/3. The §23d line (H1 0/9, PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS 2/3) is the state before Phase 74 (Fig. 9 re-read from the PDF vectors) and Phase 76 (thickness term). It needs a "superseded" note, not a re-run.
- **Polar variant.** The registry verdicts keep the rows with `polar_set == "ncrit9"` and `loads == "scaled"` (`validation_case_extras.jl` lines 986–988, 1040, 1078). So the verdict is N_crit 9 on scaled loads; N_crit 5 and x_tr 0.05 are shown only.
- **Fig. 7.** PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS's Δψ₁ is computed: the replay reads it from `data/pereira/pereira_results.csv`. Line 13 of the report ("not computed in this pass") is stale text of the script and is corrected with the script (Phase 135).
- **Unscaled replay.** With the Phase 69 loader fix the unscaled thrust is +0.7 % and torque +3.5 % from Table 3, so the unscaled result should be close; it is still added (Phase 141) so the chart has one source-chain case that carries the load error.

**Decision (author, 2026-11-09).** Unscaled Pereira cases are added with 23d's tolerances copied unchanged (Phase 141c).

---

## ISSUE-003: Report 996 Fig. 13a scaled 23c verdict is recorded as both FAIL and PASS

**Status:** closed 2026-11-12: done in Phase 135b (2026-11-10), where COMPLETED_PHASES row 27 was split per figure (the 5/24 is Fig. 14's, marked superseded); the ticket's status was not closed then. Recorded 2026-11-09.

**Summary.** `COMPLETED_PHASES.md` (phase 27) still reads "23c scaled ±2 dB **FAIL** (5/24)" for Fig. 13a. The 2026-10-28 re-run in `report996_acoustics.md` (line 72) gives 14/14 within ±2 dB. Both are about the scaled Fig. 13a load path, so the older FAIL is not visibly superseded.

**Evidence.**
- `docs/history/COMPLETED_PHASES.md` row 27: "23c scaled ±2 dB **FAIL** (5/24)" for the I-07 + I-08 re-run of 2026-10-21.
- `docs/history/reports/report996_acoustics.md` line 72: "23c scaled pressure (Fig.13a sample): 14/14 within ±2 dB."
- The Fig. 13a path uses the `scaled_RM_L51C27` load scale (see ISSUE-001), so the 14/14 result inherits the scaling caveat.

**Affected cases.** NACA996_FIG13A_H1_VS_MEAS.

**Proposed action.**
1. Mark the 5/24 FAIL as superseded by the 2026-10-28 re-run, with the date and the reason (sample size or load scale changed), in `COMPLETED_PHASES.md`.
2. Keep the scaling caveat from ISSUE-001 on the 14/14 result.
3. Do not change the ±2 dB criterion or the recorded sample.

**Not done yet.** The supersession note has not been written.

**Answer and solution (2026-11-09) → Phase 135.** There is no FAIL / PASS conflict for Fig. 13a. The 5/24 is Fig. 14's count: VALIDATION_GUIDELINE line 941 reads "scaled Fig.14 sample 5/24 within ±2 dB", and Fig. 14 has 24 points, Fig. 13a has 14. COMPLETED_PHASES row 27 puts "Fig.13a `scaled_RM_L51C27`" and "(5/24)" in one sentence, which reads as one result. Fig. 13a's own history is 6/14 (Phase 35 replay), 8/14 (2026-10-22 and Phase 69), 14/14 (Phase 72, observers on the documented side). The fix is to split row 27 into one clause per figure. Nothing is re-run.

---

## ISSUE-002: Report 996 page-12 phase value is stated three different ways

**Status:** closed 2026-11-12: done in Phase 135a (2026-11-10), where the older values carry "superseded; current 112.8°"; the ticket's status was not closed then. Recorded 2026-11-09.

**Summary.** The page-12 (Fig. 12) phase check for Report 996 is recorded with three different computed phase values, so the reported miss from the 155° reference is not consistent across the record.

**Evidence.**
- `docs/history/COMPLETED_PHASES.md` row 27: page-12 phase **FAIL (103.8° vs 155°)**, from the I-07 + I-08 re-run of 2026-10-21.
- `docs/history/reports/report996_acoustics.md` line 20 (re-run 2026-10-28, criterion VALIDATION_GUIDELINE §2.12 / 23c, frozen 2026-10-21): |Δφ − 155°| = 42.2° → FAIL (±15°). This implies a phase of about 112.8° (or 197.2°), not 103.8°.
- `docs/history/ISSUES.md` ISSUE-001 table, NACA996_P12_PHASE_VS_MEAS: **not met (109°)**.
- `docs/VALIDATION_GUIDELINE.md` line 941 (23c / 27, polar re-run 2026-10-22): page-12 |Δφ−155°| = 51.2° (which matches 103.8°, not 42.2°), and phase **109.0° (was 103.8°)**. The same paragraph therefore gives two different Δφ values for two different phase values.

**Affected cases.** NACA996_P12_PHASE_VS_MEAS (page-12 phase). Fig. 12 phase check (23c).

**Proposed action.**
1. Re-run the page-12 phase once from the current code and record the single phase value and Δφ it gives.
2. Replace the 103.8° and 109° figures in `COMPLETED_PHASES.md` and this file with that value, and add the run date.
3. Confirm the 155° reference and ±15° criterion match VALIDATION_GUIDELINE §2.12; do not change either.

**Not done yet.** No re-run has been made. The stated values have not been reconciled.

**Answer and solution (2026-11-09) → Phase 135.** The four values are four runs, not a conflict. No re-run is needed to choose between them.

| Run | Phase value | \|Δφ − 155°\| | Where |
|---|---|---|---|
| 2026-10-21 (I-07 + I-08) | 103.8° (superseded; Phase 135a) | 51.2° | COMPLETED_PHASES row 27; VALIDATION_GUIDELINE line 941 |
| 2026-10-22 (polar re-run, post-hoc) | 109.0° (superseded; Phase 135a) | 46.0° (155 − 109.0) | VALIDATION_GUIDELINE line 941 |
| 2026-10-28 (Phase 69 re-run, post-hoc) | 113.6° | 41.4° (155 − 113.6) | VALIDATION_GUIDELINE §2.14 |
| 2026-10-28 (current: x-sign of Phase 72, thickness of Phase 76) | 112.8° | 42.2° | `report996_acoustics.md` line 20; `case_error_summary.csv` (2026-11-02) prints it as 42.0 |

The current recorded value is 112.8° (miss 42.2°, not met). The 109° in ISSUE-001's table is the 2026-10-22 value. The fix is a "superseded by the 2026-10-28 run" note beside each older value, and one rounding rule in the summary writer (42.2 is printed as 42.0, Phase 145).

---

## ISSUE-001: Report 996 acoustic verdicts are scaled to measured loads and inherit the polar set

**Status:** closed 2026-11-11 by Phase 141 (`COMPLETED_PHASES.md` §8ce): the three cases are labelled "loads scaled to measured thrust and torque", and the unscaled result is drawn on each as a second line without a verdict. Recorded 2026-11-09.

**Summary.** The Report 996 acoustic cases (NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG13A_H1_VS_MEAS, NACA996_FIG14_HARMONICS_VS_MEAS) run on CCBlade loads that are multiplied up to the measured thrust and torque before the acoustics are computed. Their met verdicts therefore do not test the section polars, and NACA996_FIG14_HARMONICS_VS_MEAS is compared against the same table its scale factors come from. The cases still list the Phase 69 polar set as their input, so the polar error is present in the chain but cancelled before the comparison.

**Evidence.**
- `PAIN.jl/src/validation_case_extras.jl` (around lines 687–694): the NACA996_FIG14_HARMONICS_VS_MEAS, NACA996_FIG12_HARMONICS_VS_MEAS and NACA996_FIG13A_H1_VS_MEAS replays read scaled loads; NACA996_FIG13A_H1_VS_MEAS uses the `scaled_RM_L51C27` load scale.
- `data/report996/scale_factors.csv`: each row gives `s_T = T_meas / T_ccb` and `s_Q = Q_meas / Q_ccb`. The `T_meas` / `Q_meas` columns come from the RM L8H25a measurements.
- `docs/history/reports/report996_acoustics.md` (section "Fig. 14 (scaled to table C_T/C_Q)"): the Fig. 14 scaling is to the table's C_T / C_Q.
- `docs/VALIDATION_GUIDELINE.md` line 919 and the NACA996_FIG14_HARMONICS_VS_MEAS entry: after the Phase 69 polar change, NACA996_FIG14_HARMONICS_VS_MEAS stayed 20/24 (unchanged), and NACA996_FIG12_HARMONICS_VS_MEAS moved only 22/40 → 21/40, while the loads themselves changed.
- Scale factors at M_t 0.75 / 0.90 moved from 1.364 / 1.521 to 1.275 / 1.316 after the polar re-run, so the scaling does absorb polar changes.

**Affected cases.**

| Case | Chain | Verdict | Issue |
|---|---|---|---|
| NACA996_FIG14_HARMONICS_VS_MEAS | → Free field | met 24/24 | scaled to the same Fig. 14 table it is compared with (calibrated path, post-hoc) |
| NACA996_FIG12_HARMONICS_VS_MEAS | → Free field | met 32/40 | scaled loads; verdict does not test the polars |
| NACA996_FIG13A_H1_VS_MEAS | Blade loads → Free field | met 14/14 | scaled with RM L51C27 load scale; verdict does not test the polars |
| NACA996_P12_PHASE_VS_MEAS | → Free field | not met (109°) | reads the polar-set phase; not scaled |
| PEREIRA_FIG7_PHASE_SHIFT_VS_MEAS / 8 / 9 | → Free field | met 3/3; not met 10/14, 15/18 | Pereira uses one section; polar-affected through defects 2–3 only |

**Related.** The N_crit = 8 polar set used by these cases was fitted to TN 1546 sections 16-506 and 16-509 (Phase 69b, `polars_phase69_ncrit8.json`). The same settings produce TN1546_SECTION_POLARS_VS_MEAS's comparison. This is a calibration link: the downstream cases use a setting tuned to measured section data.

**Proposed action.**
1. Mark NACA996_FIG12_HARMONICS_VS_MEAS, NACA996_FIG13A_H1_VS_MEAS and NACA996_FIG14_HARMONICS_VS_MEAS in the case text and the chain table as "scaled to measured loads; does not test the polars", with a post-hoc label on the met verdicts.
2. Add an unscaled acoustic replay (CCBlade loads fed straight into the F1A chain, no `s_T` / `s_Q`) so the chain has a verdict that carries the polar error. Its criterion must be fixed and dated before it is run.
3. Note the N_crit calibration link in METHODOLOGY.md and VALIDATION_GUIDELINE.md.
4. Update `docs/validation_reports/case_error_summary.csv` only if a verdict changes.

**Not done yet.** No code, criterion or recorded result has been changed for this issue. Step 2 needs its criterion registered first.

**Answers and solution (2026-11-09) → Phase 141.** Read from the record and the code; nothing was run.
- **Correction to the summary.** NACA996_FIG14_HARMONICS_VS_MEAS's loads are scaled to the Fig. 14 table's C_T and C_Q; the comparison is with Fig. 14's measured harmonic pressures. The scaled quantity (load) is not the compared quantity (pressure), so this is the "V-EXP, calibrated input" class of `IMPLEMENTATION_PLAN.md` §1 and of §2.18 (Phase 85), not a calibrated path compared with its own fit data. What the three met verdicts show is narrower than the chart suggests: F1A gives the measured pressures when it is given the measured loads. They say nothing about BEMT or the polars.
- **Step 1 (label).** Each of the three gets "loads scaled to measured thrust and torque" in its title and on its coverage row, and its chain span starts at Blade loads, not Blade and polars (NACA996_FIG13A_H1_VS_MEAS already does). No verdict moves.
- **Step 2 (unscaled replay).** Three new cases (`R996_FIG12_UNSCALED`, `R996_FIG13A_UNSCALED`, `R996_FIG14_UNSCALED`) with 23c's rule copied unchanged. `report996_acoustics.md` holds no unscaled Fig. 12 / 13a / 14 residuals (only Fig. 6), so a first run is still possible; `data/report996/f1a_results.csv` must be checked for unscaled rows first, and if any were ever reported the cases are post-hoc and carry no verdict.
- **Step 3 (N_crit link).** One sentence in METHODOLOGY and in the case text of every case that reads `polars_phase69_ncrit8.json`.

**Decision (author, 2026-11-09).** Add the unscaled-load cases with the existing tolerances copied unchanged (Phase 141c). **Source found:** NACA RM L9G06a (D-26) has forward-flight thrust and power for this same blade; it is not in this repository and could give a loads case that no polar set here was fitted to.

**Caution on the new cases (author, 2026-11-09 later: "i created many validation cases that arent met and arent useful").** The five unscaled cases would very likely be five more not-met rows: the loads are up to 39 % off (NACA996_THRUST_TORQUE_VS_MEAS), and a load error passes almost straight into the level. They would say again what NACA996_THRUST_TORQUE_VS_MEAS already says. Proposed instead, for the author to confirm against the earlier decision: no new cases; each existing scaled case shows its unscaled result as a second line, without a verdict (ISSUE-029, the rule for new cases).
