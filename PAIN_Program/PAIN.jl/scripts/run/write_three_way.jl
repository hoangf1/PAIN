#!/usr/bin/env julia
# Writes docs/validation_reports/three_way_comparison.csv: for each run where NASA printed both its PAIN prediction and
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

const OUT = normpath(joinpath(@__DIR__, "..", "..", "..", "docs", "validation_reports", "three_way_comparison.csv"))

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
    mkpath(dirname(OUT))
    write(OUT, take!(io))
    println("wrote ", OUT)
end

main()
