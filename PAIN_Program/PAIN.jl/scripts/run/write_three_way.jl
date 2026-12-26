#!/usr/bin/env julia
# Writes docs/validation/results/three_way_comparison.csv: for each run where NASA printed both its PAIN prediction and
# the measurement at the same points, the measured level, NASA's PAIN and this code as it ships, side by side
# (2026-12-10; the methodology website's Validation page reads it).
#
# Display only. It runs registered cases with their recorded inputs and copies their three series; it fixes no
# criterion, changes no case and gives no verdict. Rerun it when a case below changes, then rebuild the website.
#
#   julia --project=. scripts/run/write_three_way.jl
using Pkg
Pkg.activate(joinpath(@__DIR__, "..", ".."))
using PAIN, Dates, Printf

const OUT = normpath(joinpath(@__DIR__, "..", "..", "..", "docs", "validation", "results", "three_way_comparison.csv"))

# Runs whose case prints all three at the same points, with the code as it ships. `note` says what the
# tool-to-NASA gap of that run may be read as.
const RUNS = [
    (
        case = "CR172428_LEVELS_VS_MEAS",
        run = "cr172428_trim013",
        title = "NASA's test article, CR-172428 (trim loss factor 0.13)",
        source = "CR-172428 Table 5 (measured) and Table 10 / App. B (NASA's PAIN)",
        note = "calibrated: the shipped cabin loss-factor rule was read from NASA's printout of this run (Phase 96a), " *
               "so the tool-to-NASA gap here is not evidence; the gaps to the measurement still are",
    ),
    (
        case = "CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN",
        run = "cr172428_trim2",
        title = "NASA's test article, CR-172428 (trim loss factor 2.0)",
        source = "CR-172428 Table 12 (measured and NASA's PAIN)",
        note = "held out: no default of the code was read from this run (case CR172428_TABLE12_ETAT2_LEVELS_VS_PAIN, criterion fixed 2026-10-29)",
    ),
]

function series_of(res, kind)
    s = [x for x in res.series if x.kind === kind]
    length(s) == 1 || error("$(res.id): expected one $(kind) series, found $(length(s))")
    return only(s)
end

csvq(s) = "\"" * replace(String(s), "\"" => "\"\"") * "\""

# The Merlin IVC's flight run 10 (added 2026-12-21, ROADMAP "a three-way view"): its case compares this code with
# NASA's PAIN; Table 23 prints NASA's measured cabin level beside PAIN's for the same tones, both propellers. The
# measured column is the case's information-only comparison, as on the example page; nothing here changes the case.
# Its "tool" column is the case's verdict rows: the code as it ships (floor sign +1, since 2026-12-23; until then the
# pre-correction floor sign −1 that run 10's printout follows).
const MERLIN = (
    case = "CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN",
    run = "cr172428_merlin_run10",
    title = "Merlin IVC in flight, CR-172428 flight run 10 (both propellers)",
    source = "CR-172428 Table 23 (measured and NASA's PAIN) and App. D (NASA's deck and field)",
    note = "held out: the criterion was fixed 2026-11-15 before any H1, H5 or upsweep run, and every both-sides level " *
           "includes the upsweep side (downsweep H2-H4 alone had been seen). The tool runs the code as it ships (floor " *
           "sign +1 since 2026-12-23, after the result was known; the older sign −1, which this project infers NASA " *
           "used for this run, is the case's information rows); NASA's 95 % limits on the measured levels are wide, " *
           "so the measured column carries no verdict",
)

function merlin_rows()
    res = PAIN._run_flight10_repro()
    res.id == MERLIN.case || error("unexpected case $(res.id)")
    tool = res.inputs_echo.both
    t23 = sort([r for r in PAIN.r172428_table23() if r.run == 10]; by = r -> r.H)
    length(t23) == length(tool) || error("Merlin: $(length(t23)) Table 23 rows, $(length(tool)) code levels")
    return [
        (;
            point = "$(round(Int, PAIN.FLIGHT10_BPF_Hz * 60 / 4)) rpm (4 blades) H$(r.H)",
            f_Hz = r.H * PAIN.FLIGHT10_BPF_Hz,
            measured = r.measured,
            nasa = r.both,
            tool = tool[i],
        ) for (i, r) in enumerate(t23)
    ]
end

function main()
    io = IOBuffer()
    println(io, "# generated $(Dates.today()) by scripts/run/write_three_way.jl; display only, no verdict")
    println(io, "run,case,title,source,note,point,f_Hz,measured_dB,nasa_dB,tool_dB")
    for r in RUNS
        res = run_validation_case(r.case)
        nasa, meas, tool =
            series_of(res, :reference_points), series_of(res, :measured_points), series_of(res, :computed_points)
        n = length(res.table)
        (length(nasa.y) == length(meas.y) == length(tool.y) == n) || error("$(r.case): series lengths differ")
        for (i, row) in enumerate(res.table)
            (nasa.x[i] == meas.x[i] == tool.x[i] == row.x) || error("$(r.case): points out of order at $i")
            isapprox(row.computed, tool.y[i]; atol = 1e-9) || error("$(r.case): table and series disagree at $i")
            println(
                io,
                join(
                    [
                        r.run,
                        r.case,
                        csvq(r.title),
                        csvq(r.source),
                        csvq(r.note),
                        csvq(row.quantity),
                        @sprintf("%.1f", row.x),
                        @sprintf("%.2f", meas.y[i]),
                        @sprintf("%.2f", nasa.y[i]),
                        @sprintf("%.2f", tool.y[i]),
                    ],
                    ",",
                ),
            )
        end
        println("  ", r.case, ": ", n, " points")
    end
    m = MERLIN
    rows = merlin_rows()
    for row in rows
        println(
            io,
            join(
                [
                    m.run,
                    m.case,
                    csvq(m.title),
                    csvq(m.source),
                    csvq(m.note),
                    csvq(row.point),
                    @sprintf("%.1f", row.f_Hz),
                    @sprintf("%.2f", row.measured),
                    @sprintf("%.2f", row.nasa),
                    @sprintf("%.2f", row.tool),
                ],
                ",",
            ),
        )
    end
    println("  ", m.case, ": ", length(rows), " points")
    mkpath(dirname(OUT))
    write(OUT, take!(io))
    println("wrote ", OUT)
end

main()
