# PAIN recreation flowcharts

| Diagram | What it shows |
|---------|---------------|
| [1. Overview](#1-overview) | Total flowchart: aircraft + e11 → grid → cabin → checks |
| [2. NASA validation (e11)](#2-nasa-validation-e11) | Measured free-field → GEXT → cabin → T1/T2 |
| [3. Aircraft validation](#3-aircraft-validation) | BEMT+F1A source and experiment checks |
| [4. Shared cabin model](#4-shared-cabin-model) | Blocking, modes, trim, PAIN main |
| [5. Coverage chart](#5-coverage-chart) | The chain stages each case runs (GUI Coverage tab) |

Colour key in diagrams: green = check exists and passes as stated; orange = planned / differs / calibrated; blue = calibrated surrogate; red = blocked / fail. **Status and evidence live in the tables under each diagram**, not inside nodes. Detail: `IMPLEMENTATION_PLAN.md`.

## Changes

Dated notes of what changed in the flow: [history/FLOWCHART_CHANGES.md](../history/FLOWCHART_CHANGES.md).

## 1. Overview

What a run of the program does, in order, with what each stage hands to the next: only the path the program runs; the
NASA test-article path the validation cases use is §2. The numbers are the methodology's stages; each package is named
after the method it computes.

```mermaid
flowchart TB
  IN["Your inputs<br/>propeller, flight, placement, fuselage, structure, lining"]
  POL["0 · Airfoil polars c_l(α), c_d(α)<br/>a run: the built-in model<br/>(lift slope 2π, stall clamp, drag rise)"]
  XF["0 · XFOIL tables + Viterna extension<br/>c_l, c_d against α, Reynolds, Mach<br/>made ahead of time<br/>(Report 996 and Pereira cases only)"]
  S1["1 · Blade loads and radiated sound<br/>BEMT (CCBlade.jl), then F1A (AcousticAnalogies.jl)"]
  S2["2 · Blocking, Eq. 43<br/>the skin raises the incoming pressure"]
  S3["3 · Cabin acoustic modes<br/>CYL2D, App. C"]
  S4["4 · Wall vibration modes<br/>App. D"]
  S5["5 · Lining and losses<br/>App. A, Eqs. 77–83"]
  S6["6 · Coupling and sum, Eq. 8"]
  S8["8 · dB(A) and speech interference level"]
  IN --> S1
  POL -->|"lift and drag of each blade section"| S1
  XF -.->|"in place of the built-in model"| S1
  style XF stroke-dasharray: 4 3
  S1 -->|"tone pressure at each skin point: amplitude, phase"| S2
  S2 -->|"pressure on the skin"| S6
  IN --> S3 -->|"cabin modes: frequency, shape"| S6
  IN --> S4 -->|"wall modes: frequency, shape, mass"| S6
  IN --> S5 -->|"transmission, loss factors"| S6
  S6 -->|"level of each tone in the cabin"| S8
```

Stage 7 of the methodology is not a step of a run: it is the whole chain compared with NASA's printout and with
measurement (the validation cases).

## 2. NASA validation (e11)

Purpose: cabin model vs NASA published results. No BEMT + F1A.

```mermaid
flowchart LR
  S["e11 free field"]

  subgraph EXT["Grid extension"]
    direction TB
    E1["Fill 160 points"]
    E2["Code check"]
    E3["GEXT bound"]
  end

  CAB["Shared cabin"]

  subgraph VAL["Interior SPL"]
    direction TB
    V1["Tonal T1"]
    V2["Broadband T2"]
    V3["Band diagnostic"]
  end

  S --> E1
  E1 --> CAB
  E1 -.-> E2
  E1 -.-> E3
  CAB --> V1 & V2
  V1 -.-> V3
  V2 -.-> V3

  style S fill:#e8ffe8
  style CAB fill:#fff4e8
  style V1 fill:#fff4e8
  style V2 fill:#fff4e8
  style E2 fill:#fff4e8
  style E3 fill:#fff4e8
  style V3 fill:#fff4e8
```

| Block | Status / evidence | Where |
|-------|-------------------|-------|
| e11 free field | δ_dig ≤ 1 dB | E11_FREEFIELD; `e11_delta_dig.md` |
| Fill 160 points | V-ASSUMED GEXT | `grid_extension.jl` |
| Code check | Grid formulas | MANUAL_FIG3_GRID_CHECK |
| GEXT bound | Variants flip T1 → not claimable | GEXT_BOUND; phase 32 |
| Shared cabin | Untuned CR-3813 chain | Diagram 4 |
| Tonal T1 | Calibrated / GEXT-bound | T1; REPRO_18b; E18_TONES |
| Broadband T2 | Surrogate + Eq. 19 | T2; T2_EQ19; CR3813_FIGE21_E22_NR_VS_PAIN_AND_MEAS; E15 |
| Band diagnostic | E-7 bands | (diagnostic) |
| Fig E-12 | 29/31 within 3.41 dB | CR3813_FIGE12_BLOCKED_SPL_VS_PAIN; `e12_blocking.md` |

## 3. Aircraft validation

Purpose: free-field source vs BBN, Report 996, Pereira. Cabin result is extrapolation.

```mermaid
flowchart LR
  IN["XFOIL polars"]

  subgraph FWD["Airfoil BEMT+F1A"]
    direction TB
    A1["aircraft.json"]
    A2["BEMT (CCBlade.jl)"]
    A3["F1A free-field p (AcousticAnalogies.jl)"]
    A1 -->|geo| A2
    A2 -->|L, D| A3
  end

  subgraph CHK["Checks"]
    direction TB
    C1["BBN phase"]
    C2["Report 996"]
    C3["Pereira"]
    C4["Unit tests"]
  end

  CAB["Shared cabin"]
  APP["dB(A), SIL"]
  ST["Source status"]

  IN -.-> A1
  A3 --> CAB
  A3 -.-> C1 & C2 & C3 & C4
  CAB --> APP
  C1 & C2 & C3 -.-> ST
  ST -.-> APP

  style C1 fill:#ffe8e8
  style C2 fill:#fff4e8
  style C3 fill:#fff4e8
  style C4 fill:#e8ffe8
  style ST fill:#ffe8e8
  style APP fill:#f3e5f5
```

| Block | Status / evidence | Where |
|-------|-------------------|-------|
| Polars | Viterna fixed pre-comparison; truncated entries regenerated 2026-10-22; display of curves + measured overlay + coverage (`NACA996_SECTION_POLARS_DISPLAY` panel 4: one colour per α) | UT_POLAR, NACA996_SECTION_POLARS_DISPLAY, PEREIRA_SECTION_POLARS_DISPLAY |
| BEMT (CCBlade.jl) | T, Q / C_T, C_P | NACA996_THRUST_TORQUE_VS_MEAS, PEREIRA_THRUST_TORQUE_VS_MEAS |
| F1A free-field p | Shared `evaluate_propeller_source` | `propeller_ccblade.jl` |
| BBN phase | Common time base; I-19 pair φ_b−φ_a (post-hoc) | CR158919_PHASE_KINEMATICS_VS_HAND, CR158919_CIRC_PHASE_VS_MEAS, BBN_LONG |
| Report 996 | Amplitude matrix; A_rms convention | R996_FIG*; CODE_F1A_VS_GUTIN |
| Pereira | Forward flight | PER_FIG6–9 |
| Unit tests | V-CODE; run with a load check, Aqua.jl and lint on every pull request and push to `main` (`.github/workflows/ci.yml`, 2026-12-22) | CODE_F1A_VS_GUTIN, CR158919_PHASE_KINEMATICS_VS_HAND; `docs/developer/TESTS.md` |
| Shared cabin / dB(A) | X-EXTRAP | A_CABIN; Run tab |
| Open author | I-17 amplitude | `VALIDATION_GUIDELINE.md` |
| Aircraft cabin guard / tags | 29b/29c done 2026-10-22 | `aircraft_provenance.jl`; §2.10 guard column |
| Parametric cabin blocks | 30a–30d done 2026-10-22 | `cabin_blocks=:parametric` (aircraft default); App. D + Eq.19; `parametric_regression.md` |
| Uncertainty (epistemic band) | 31a–31f done 2026-10-22 | `UNC_COVER` `:not_met` (H2/H3); aircraft H1–H3 band; after I-19 k≈0.09, phase (i) does not dominate; not a CI |

## 4. Shared cabin model

Both paths feed the same blocks (IN → FUNC → OUT → VERIFY).

```mermaid
flowchart LR
  GRID["Free-field grid"]

  subgraph BLK["Blocking Eq. 43"]
    direction TB
    B_IN["Free-field + γ"]
    B_FUNC["F(γ)"]
    B_OUT["Blocked pressures"]
    B_VAL["p.68 check"]
    B_VAL2["Fig E-12"]
    B_IN --> B_FUNC --> B_OUT
    B_OUT -.-> B_VAL
    B_OUT -.-> B_VAL2
  end

  subgraph MRP["Structural modes"]
    direction TB
    M_IN["Geometry, materials"]
    M_FUNC["Ritz / App. D"]
    M_OUT["f_r, ψ_r"]
    M_VAL["Table D-1"]
    M_IN --> M_FUNC --> M_OUT
    M_OUT -.-> M_VAL
  end

  subgraph CYL["CYL2D"]
    direction TB
    C_IN["θ0, L_c, a"]
    C_FUNC["App. C"]
    C_OUT["ω_n, Φ_G"]
    C_VAL["Table C-1"]
    C_IN --> C_FUNC --> C_OUT
    C_OUT -.-> C_VAL
  end

  subgraph PAIN["PAIN main"]
    direction TB
    P_IN["Modes + blocked + trim"]
    F2["Coupling f′"]
    F3["Ψ_G"]
    F4["Trim"]
    F5["Loss factors"]
    F6["Tone pressure Eq. 8"]
    F7["HF broadband"]
    P_OUT["Interior SPL"]
    P_IN --> F2 --> F3 --> F6
    P_IN --> F4 --> F5 --> F6
    F5 --> F7
    F6 --> P_OUT
    F7 --> P_OUT
  end

  GRID --> B_IN
  B_OUT --> P_IN
  M_OUT --> P_IN
  C_OUT --> P_IN

  style F2 fill:#fff4e8
  style F3 fill:#fff4e8
  style F4 fill:#dbe9ff
  style F5 fill:#dbe9ff
  style F6 fill:#fff4e8
  style F7 fill:#fff4e8
  style B_VAL fill:#e8ffe8
  style B_VAL2 fill:#fff4e8
  style C_VAL fill:#fff4e8
  style M_VAL fill:#fff4e8
  style GRID fill:#ffe8e8
```

| Block | Status / evidence | Where |
|-------|-------------------|-------|
| Free-field grid | Upper quarter; ℓ = 1 at φ_p | MANUAL_FIG3_GRID_CHECK; 12b |
| Blocking F(γ) | ≤ 0.06 dB on p.68 | CR172428_P68_BLOCKING_VS_PRINTED |
| Fig E-12 | 29/31; 2 H3 aft fail | CR3813_FIGE12_BLOCKED_SPL_VS_PAIN |
| Structural modes | App. D solver on NASA's decks: Merlin IVC list met (CR172428_MERLIN_STRUCT_MODES_VS_PAIN, held out); Table D-1 32/32 shown without a verdict (calibrated: floor form selected by matching it, ISSUE-052); D-1 seed and calibrated Ritz off the map | CR172428_MERLIN_STRUCT_MODES_VS_PAIN, CR3813_APPD_SOLVER_VS_TABLED1 |
| CYL2D | Ratios / Φ_G / symmetry | CR3813_CABIN_MODES_VS_TABLEC1 |
| Trim / loss | App. A; E-14 / E-15 | UT_TRIM, CR3813_FIGE14_CABIN_LOSS_VS_PAIN, CR3813_FIGE15_WALL_LOSS_VS_MEAS |
| Coupling / Ψ_G / Eq. 8 | Default tone path | UT_EQ8; 17a–17f |
| HF broadband | Surrogate default; Eq. 19 | 38b–38c; T2_EQ19 |
| SRC_TA amplitude | I-17 open (√2) | `VALIDATION_GUIDELINE.md` §2.1 |

## 5. Coverage chart

The GUI's Coverage tab and `VALIDATION_GUIDELINE.md` §0 draw one row per case over the nine program stages it runs, from its `Chain span` and `Compared with` fields in §2.13 (`src/validation_coverage.jl`). By default only the cases with a verdict are shown.

```mermaid
flowchart LR
  S1["Blade and polars"] --> S2["Blade loads"] --> S3["Free field"] --> S4["Skin field"] --> S5["Wall modes"] --> S6["Cabin modes"] --> S7["Damping and trim"] --> S8["Interior tones"] --> S9["Bands and dB(A)"]
```

| Colour | Compared with |
|---|---|
| green | measurement |
| purple | NASA's printed prediction |
| grey | verification |

A case without a verdict is drawn pale (only with "Show cases without a verdict").

The block map that stood here (one `total` flowchart of blocks with case chips) was retired in Phase 147 (2026-11-10, ISSUE-015).
