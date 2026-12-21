# Reference sources

Every report in this folder, with its citation and where the official copy is. Since 2026-12-21 the folder's files are
kept on the author's machine only (`references/.gitignore`): the public repository holds this list, not the copies. The core sources were catalogued here
on 2026-12-10 (they were in the folder before this list began); the later sections are by date of download.

## Core sources (catalogued 2026-12-10)

| File | Report | NTRS | SHA-256 |
|------|--------|------|---------|
| `Pain Methodology.pdf` | Pope, Wilby, Wilby: *Propeller aircraft interior noise model*, NASA CR-3813, July 1984 (PAIN's method: the equations and Appendices A–E, with the test-article run) | https://ntrs.nasa.gov/citations/19840021618 | `b4f67711a4ee53ce90b7572e9fb7be9f9e59f78fa97fead2d87e6826a8f0e485` |
| `Pain User Manual.pdf` | Wilby, Pope: *Propeller aircraft interior noise model: user's manual for computer program*, NASA CR-172425, January 1985 (the program's inputs, cards and printed outputs) | https://ntrs.nasa.gov/citations/19870008969 | `1f5d81a2979620c0eaf0ef1e8d06088b84126dd5bca064b2cf2195890b385a18` |
| `Pain Validation.pdf` | Pope: *Propeller aircraft interior noise model utilization study and validation*, NASA CR-172428, September 1984 (NASA's own runs of PAIN against laboratory and flight measurements, with their printed inputs and outputs) | https://ntrs.nasa.gov/citations/19870002143 | `e44af198963f238251abd876dbd3e178c3ad779e34ce3d5ed6b64bf07ebb2a6b` |
| `NASA Report 996.pdf` | Hubbard, Regier: *Free-space oscillating pressures near the tips of rotating propellers*, NACA Report 996, 1950 (measured propeller tones near a static propeller) | https://ntrs.nasa.gov/citations/19930092054 | `d6e2f50144107f7fb7b1de74e56531eff429709c62c38b929b712a5f9a3d7c54` |
| `NASA Contractor Report 158919.pdf` | Piersol, Wilby, Wilby: *Evaluation of Aero Commander propeller acoustic data: static operations*, NASA CR-158919, May 1978 (tone level and phase on the fuselage) | https://ntrs.nasa.gov/citations/19790004686 | `b31e388039042a834b7b811560d8d44e907509387866447a01b9b18a4c955261` |
| `NASA Contractor Report 159124.pdf` | Piersol, Wilby, Wilby: *Evaluation of Aero Commander propeller acoustic data: taxi operations*, NASA CR-159124, July 1979 (tone phase on the fuselage) | https://ntrs.nasa.gov/citations/19790023880 | `f88185d45218d6f16cb342f44e5e7063b015bb92f3bf402fc6659827eeda0641` |
| `Pereira.pdf` | Pereira, Ragni, Romani, Casalino: *Accuracy assessment of noise prediction of propellers via numerical simulation, analytical methods, and experimental campaigns*, Aerospace Science and Technology 177 (2026) 112963 (forward-flight propeller tones, measured and computed) | https://doi.org/10.1016/j.ast.2026.112963 | `dce71cc74afaadadcf89f6a722d665e9c0d82d07eb330398d0b359bd6987a3ca` |
| `Foil Geom for Wu (Russell).pdf` | Russell, Sekula: *Comprehensive analysis modeling of small-scale UAS rotors*, AHS International 73rd Annual Forum, 2017 (blade section data, `data/russell/`) | https://ntrs.nasa.gov/citations/20170011320 | `e31e8b79f6435c28cd016daddf38782c67005f1fd1d4e746a85011b52196596c` |
| `Hartzell_114-8.pdf` | Hartzell Propeller: *Manual 114-8, constant speed and feathering two- and three-blade propeller: inspection, repair and overhaul instructions*, reprinted January 1991 (the 9333C blade table) | maker's manual; no official online copy recorded | `ab1d4830b739cbd417d8de11c5bf689b52b5bcfccf4505bc5c49764d55b2592d` |

## Added 2026-10-22

Downloaded 2026-10-22 from the NASA Technical Reports Server (public use permitted) for the airfoil-polar display and the high-Mach polar gap (Report 996 sections at tip Mach 0.75–0.90; the XFOIL grid stops at M = 0.72). Independent airfoil data: not the propeller noise or load data the source cases are compared against.

| File | Report | NTRS | SHA-256 |
|------|--------|------|---------|
| `NACA_TN_1546.pdf` | Lindsey, Stevenson, Daley: *Aerodynamic characteristics of 24 NACA 16-series airfoils at Mach numbers between 0.3 and 0.8*, NACA TN 1546, 1948 | https://ntrs.nasa.gov/citations/19930082349 | `7c8439ab42d4ccaa4e744b1bb23dc80a6a539c796dda02b7bc67374493f5ee55` |
| `NACA_TR_824.pdf` | Abbott, von Doenhoff, Stivers: *Summary of airfoil data*, NACA Report 824, 1945 | https://ntrs.nasa.gov/citations/19930090976 | `9f27283b704821192fc9dba4ed625f62002903b5127bc869cd04ac0a5cc54efd` |
| `NACA_Report_1012.pdf` | Delano: *Investigation of the NACA 4-(5)(08)-03 and NACA 4-(10)(08)-03 two-blade propellers at forward Mach numbers to 0.725 to determine the effects of camber and compressibility on performance*, NACA Report 1012, 1951 (downloaded 2026-11-14; Fig. 5: forward-flight thrust and power of the Report 996 blade, Phase 153) | https://ntrs.nasa.gov/citations/19930092067 | `0065fae757a53d03b22e947782fa2cd2dfac4444a4e2d2ea84639a1213a5963c` |
| `NACA_Report_1377.pdf` | Kurbjun, Vogeley: *Measurements of free-space oscillating pressures near propellers at flight Mach numbers to 0.72*, NACA Report 1377, 1958 (downloaded 2026-11-15; flight tests of two 3.40 m four-blade propellers, near-field harmonic levels in Tables I and II, blade form in Fig. 2; Phase 156) | https://ntrs.nasa.gov/citations/19930092360 | `746945f04d806d21c3f00ca7a90374195397e6a5c1660d7b99afc8f1b68588a2` |
| `NACA_TN_3417.pdf` | Vogeley, Kurbjun: *Measurements of free-space oscillating pressures near a propeller at flight Mach numbers to 0.72*, NACA TN 3417, 1955 (downloaded 2026-11-15; names the rectangular blade, Hamilton Standard 6547A-6, and the blade count; superseded by Report 1377) | https://ntrs.nasa.gov/citations/19930084203 | `19082920a77c2ce8704c2adc04d0c4891801112f5c35dff96c569f17b030efd1` |

**TN 1546 coverage.** Langley 24-inch high-speed tunnel, 5-inch chord, Re about 0.85–2×10⁶, M 0.3 to about 0.8; c_l, c_d, c_m vs M at fixed α (Fig. 3, Table I index); not corrected for wall interference (about 2 % on M at supercritical speeds, p. 6); data near choking omitted. Stated accuracy: c_l ±0.005, c_d ±0.0005, α ±0.1° (p. 5). Report 996 sections with an exact match: 16-312 (Fig. 3j), 16-506 (3n), 16-509 (3o); the others have neighbours in thickness or camber.

**Report 824.** Low-speed section data (Langley two-dimensional tunnel, Re 3–9×10⁶), including NACA 4412 for the Pereira case.

**Tool (not in the repo).** XFOIL 6.99 (Windows build), from https://web.mit.edu/drela/Public/web/xfoil/XFOIL6.99.zip, installed outside the repository (SHA-256 `c17342f84ae260c2b11a74cd0e2fb8189a5f8954c6bb7a8467a0f27055c7faea`). `data/polars/xfoil_polars.py` reads it through `XFOIL_EXE`.

## Added 2026-10-23 (block validation, phases 41–43)

| File | Report | NTRS |
|------|--------|------|
| `NASA_TP_1964.pdf` | Willis, Daniels: *Experimental study of noise reduction for an unstiffened cylindrical model of an airplane fuselage*, NASA TP-1964, 1981 (0.508 m bare cylinder; reverberant and propeller noise reduction; reverberation times) | https://ntrs.nasa.gov/citations/19820007006 |
| `NASA_TP_2444.pdf` | Willis, Mayes, Daniels: *Effects of propeller rotation direction on airplane interior noise levels*, NASA TP-2444, 1985 | https://ntrs.nasa.gov/citations/19850022454 |
| `NASA_CR_159363.pdf` | Pope, Rennison, Wilby: *Analytical prediction of the interior noise for cylindrical models of aircraft fuselages for prescribed exterior noise fields, Phase I*, NASA CR-159363, 1980 (CR-3813 Ref. [3]: f_qM for L ≠ L_c, Eq. 25; downloaded 2026-10-23) | https://ntrs.nasa.gov/citations/19810010273 |
| `NASA_CR_172384.pdf` | Wilby, Wilby: *Application of stiffened cylinder analysis to ATP interior noise studies*, NASA CR-172384, 1984 | https://ntrs.nasa.gov/citations/19840025076 |
- `NASA_TP_1964.pdf`: SHA-256 `3aa1e8ec731d0453bb8b7256f0bcd7713b50c198c062b9b4a2a8d97f74a5473e`
- `NASA_TP_2444.pdf`: SHA-256 `f4ad05c839de9a6ff9b80cc9c886e27534f37ef1b21952d286ab6c3d5caef202`
- `NASA_CR_159363.pdf`: SHA-256 `10b21b9ce3ad2ab29182abc7e6f40f34d237bd2b95ec8e31898fc714141f884e`
- `NASA_CR_172384.pdf`: SHA-256 `05681043fe82e2d7e63ebf040c710f71cc05929c415627c9d74df016d8af8764`

## Added 2026-10-23 (Phase 48)

| File | Report | NTRS |
|------|--------|------|
| `NASA_RP_1218.pdf` | Brooks, Pope, Marcolini: *Airfoil self-noise and prediction*, NASA RP-1218, 1989 (BPM model; App. D code listing and Tables D2/D3) | https://ntrs.nasa.gov/citations/19890016302 |
- `NASA_RP_1218.pdf`: SHA-256 `0c22690c6216c4355c0da7e09ce0d1a1dd96a2b88d3d8abda30e293b3db76006`

## Added 2026-10-23 (Phase 59)

| File | Report | NTRS |
|------|--------|------|
| `NASA_CR_172490.pdf` | May, Plotkin, Selden, Sharp: *Lightweight sidewalls for aircraft interior noise control*, NASA CR-172490, 1985 (Sharp double-panel model with sound bridges, §2.3; Panel D prediction Fig. 15) | https://ntrs.nasa.gov/citations/19870002890 |
- `NASA_CR_172490.pdf`: SHA-256 `1c1ea678a0cbd959d4b3864e5f357db53a59653f845e49ce3add5d48d0749d22`

## Added 2026-10-30

| File | Report | NTRS |
|------|--------|------|
| `NASA_CR_178004.pdf` | Wilby, McDaniel, Wilby: *In-flight acoustic measurements on a light twin-engined turboprop airplane*, NASA CR-178004, November 1985 (Gulfstream Commander 695A; exterior and interior levels per propeller harmonic, untreated and fibreglass-treated cabin; 238 pages) | https://ntrs.nasa.gov/citations/19860010618 |
- `NASA_CR_178004.pdf`: SHA-256 `3c7b58b3ff0d7c74adc30a384a0b2cbee3b7e9da8549f8c231dbab1630732a6a`

## Added 2026-11-09 (planning of Phases 135–151; author's go-ahead in session)

Downloaded 2026-11-09 from the NASA Technical Reports Server. Read notes: `docs/history/IMPLEMENTATION_PLAN.md` §2.5.

| File | Report | NTRS |
|------|--------|------|
| `NASA_CR_165869.pdf` | Pope, Wilby: *Analytical prediction of the interior noise for cylindrical models of aircraft fuselages for prescribed exterior noise fields. Phase II: Models for sidewall trim, stiffened structures, and cabin acoustics with floor partition*, NASA CR-165869, April 1982 (cabin finite-difference grid rule, pp. 60–61; trim model; test linings) | https://ntrs.nasa.gov/citations/19820015078 |
| `NASA_CR_159668.pdf` | Magliozzi, Brooks: *Advanced turbo-prop airplane interior noise reduction: source definition*, NASA CR-159668, October 1979 (pressures on a rigid semicylinder beside a model prop-fan; pressure doubling against incidence angle, Table VI and Fig. 21) | https://ntrs.nasa.gov/citations/19800005626 |
- `NASA_CR_165869.pdf`: SHA-256 `0c44d4eae35035c322dbd6249d3b5bfdbfdfaca269096dd99aaf454749dd1cb7`
- `NASA_CR_159668.pdf`: SHA-256 `f31b2c3ff42a73a2bc07348e0ad5ddcdbe2ffeed6ea4a6cc6802d920efe75371`

## Moved from Cabin_Noise 2026-11-30 (Cabin_Noise removed at the author's request)

Downloaded 2026-11-02 from the NASA Technical Reports Server (public use permitted) for Cabin_Noise; TM-85722 was read for the 695A structure in the ISSUE-046 search.

| File | Report | NTRS | SHA-256 |
|------|--------|------|---------|
| `NASA_CR_132602.pdf` | Wilby, Scharton: *Acoustic transmission through a fuselage sidewall*, NASA CR-132602, 1975 (BBN Report 2742) | https://ntrs.nasa.gov/citations/19750010899 | `153677205699f2a6badec401b9e9fa828880a31bb34a8548d2b6c2ddde0ce4ff` |
| `NASA_TM_85722.pdf` | Mixson, O'Neal, Grosveld: *Investigation of fuselage acoustic treatment for a twin-engine turboprop aircraft in flight and laboratory tests*, NASA TM-85722, 1984 | https://ntrs.nasa.gov/citations/19840008879 | `d4d6ac13ec6db822ec35992fad199861d63c02ecab18383dd559a0a1355b0d40` |

## Added 2026-12-20/21 (the aircraft comparisons: ATR 72-500, Dash 8 Q400, Dornier Do728; ISSUE-060, ISSUE-061)

Stored here: public-domain US government reports only. Every source was read before it was used; the values taken from
each are listed in the example that cites it (`PAIN.jl/examples/*`) and in `docs/history/reports/aircraft_comparisons_2026-12-20.md`
and `issue060_first_tone_2026-12-21.md`.

| File | Report | Official copy | SHA-256 |
|------|--------|---------------|---------|
| `NIOSH_HETA_2002-0354-2931.pdf` | Tubbs: *Health hazard evaluation report HETA 2002-0354-2931, Horizon Air, Seattle, Washington*, NIOSH, February 2004 (Dash 8 Q400 cabin levels in cruise with the noise and vibration suppression working, Table 1 and Fig. 2; Bombardier's quoted reductions) | https://stacks.cdc.gov/view/cdc/170817 | `82d2d3b2ef7c66d2ee7cc30e8662379659f667c21d9ada80ecbb45cdd1ec3af1` |
| `NASA_LCTR2_20130013992.pdf` | Grosveld, Cabell, Boyd: *Interior noise predictions in the preliminary design of the Large Civil Tiltrotor (LCTR2)*, NASA (the Q400 sidewall after ISVR TM 983: skin, frames, stringers, trim; the Q400 cruise and cabin conditions, Table 2) | https://ntrs.nasa.gov/citations/20130013992 | `385e268947ea361a3ece6cf76d737d74e4e734a30cf074aea948023fb86aee81` |

Copyright with their authors or publishers. Those with a file name are in this folder on the author's machine (like every
file here since 2026-12-21). Lee et al. 2023 and Algermissen et al. 2014 are behind publishers' paywalls and have no
copy here.

| File | Report | Official copy | SHA-256 |
|------|--------|---------------|---------|
| `Mueller_ICAS2022_ATR72_cabin.pdf` | Müller, Lindner, Norrefeldt, Song, Mansfield, Vink: *Measurement of noise and indoor climate on board a turboprop airplane flight*, ICAS 2022 (an in-service ATR 72 in cruise at 17,000 ft: Class 1 levels row by row, Fig. 17; the 1/12-octave cruise spectrum with the 100 Hz propeller tone, Fig. 14) | https://www.icas.org/icas_archive/ICAS2022/data/papers/ICAS2022_0115_paper.pdf | `2b0a6a4ad475751565392f4f0028b60f806d8b38eb22e93a31f3d147bbbf1997` |
| `(not stored)` | Lee, Garg, Lim, Lee: *Comparison of cabin noise of turboprop and turbofan aircrafts*, Applied Acoustics 214 (2023) 109651 (ATR 72-500 cabin levels from a phone app, overall only) | https://doi.org/10.1016/j.apacoust.2023.109651 | – |
| `Misol_2019_Do728_active_linings.pdf` | Misol: *Full-scale experiments on the reduction of propeller-induced aircraft interior noise with active trim panels*, DLR, preprint submitted to Applied Acoustics, 2019 (the Dornier Do728 ground test: tones, levels, Table 2 cabin reverberation time) | https://elib.dlr.de/129910/1/misol2019_AA.pdf | `427b7a75600b3701ba961ee7244405b5f15e150d305b56368afa1cea55023327` |
| `Plaumann_2025_A320_cabin_excitation.pdf` | Plaumann, Kletschkowski, Chodvadiya, Hein: *Inverse test based estimation of equivalent acoustic excitation based on aircraft cabin response measurements*, HAW Hamburg, 2025 (an A320 fuselage section's reverberation time, p. 9) | https://reposit.haw-hamburg.de/bitstream/20.500.12738/18300/1/U-025_Plaumann.pdf | `2dcdce19175335059c29e2026000852e350581d08627e1b86cb24e1414096d51` |
| `EASA_TCDS_P002_Dowty_R408.pdf` | EASA: *Type-certificate data sheet P.002, Dowty Propellers R408 series*, issue 3, 5 March 2008 (the Q400's propeller: 4.115 m, 6 blades, 1020 rpm take-off, rotation) | https://www.easa.europa.eu/en/document-library/type-certificates/propeller-cs-p/easap002-dowty-r-408-series-propellers | `d821454577c61d4d1f681031b07df4fdda8b414b1f5523466132b63175805c7a` |
| `DeHavilland_Dash8-400_spec_sheet_2025.pdf` | De Havilland Aircraft of Canada: *Dash 8-400 spec sheet*, January 2025 (PW150A, maximum cruise power, maximum cruise speed and altitude) | https://dehavilland.com/wp-content/uploads/2025/01/DHC_Dash8_SpecSheet_v9_DIGITAL.pdf | `a6acf1f8fd47f7801fec90b3fd6f1080900e8c885c6ba4639137679df66c6767` |
| `Couture_2000_Dash8Q_cabin_noise.pdf` | Couture, Buckley, Burns, Petzke: *Passenger cabin noise comfort evolution of the Dash-8Q*, Canadian Acoustics 28(3), 2000, p. 58 (Bombardier's tuned vibration absorbers and the ANVS system) | – | `859d50b27f948196e936f72069b8dcb6f236f592502da0d4817c5a7113abd4eb` |
| `(not stored)` | Algermissen, Meyer, Appel, Monner: *Experimental synthesis of sound pressure fields for active structural acoustic control testing*, J. Intelligent Material Systems and Structures 25(7), 2014 (the Do728 array's field; not read: no open full text) | https://doi.org/10.1177/1045389X13493361 | – |

