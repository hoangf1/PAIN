#!/usr/bin/env julia
# Merlin IVC in flight (NASA CR-172428, flight run 10): the example page of the validation case
# CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN (2026-12-20). Runs the case as it ships, adds NASA's measured cabin levels
# (Table 23, information only) and writes results.json and index.html next to this file. Nothing here changes the case,
# its criterion or its verdict.
#   julia --project=../.. run_merlin_example.jl          (from this folder)
using Pkg
Pkg.activate(joinpath(@__DIR__, "..", ".."); io = devnull)
using PAIN, JSON3, Dates

const HERE = @__DIR__
const CASE = "CR172428_MERLIN_FLIGHT10_LEVELS_VS_PAIN"

t0 = time()
res = PAIN._run_flight10_repro()
res.id == CASE || error("unexpected case $(res.id)")
e = res.inputs_echo
t23 = sort([r for r in PAIN.r172428_table23() if r.run == 10]; by = r -> r.H)
# Table 23's second measured estimate (column measured_alt_dB; "-" where not printed)
alt =
    let rows = [split(l, ",") for l in eachline(PAIN._r172428_csv("table23_flight_levels.csv")) if !startswith(l, "#")]
        hdr = rows[1]
        ia, ir, ih = findfirst(==("measured_alt_dB"), hdr), findfirst(==("run"), hdr), findfirst(==("H"), hdr)
        r10 = sort([r for r in rows[2:end] if r[ir] == "10"]; by = r -> parse(Int, r[ih]))
        [r[ia] == "-" ? nothing : parse(Float64, r[ia]) for r in r10]
    end
deck = [
    (; part = String(f[1]), quantity = String(f[2]), value = String(f[3]), unit = String(f[4]), card = String(f[5])) for f in
    [split(l, ",") for l in eachline(PAIN._r172428_csv("appC_merlin_mrp_deck.csv")) if !startswith(l, "#")][2:end]
]
out = Dict(
    "written" => string(Dates.today()),
    "case" => CASE,
    "verdict" => String(res.verdict),
    "reason" => res.reason,
    "criterion" => e.criterion,
    "criterion_fixed" => e.date,
    "within_counts" => e.counts,   # rows within ±3 dB of PAIN, of 5, per form
    "bpf_Hz" => round(PAIN.FLIGHT10_BPF_Hz; digits = 2),
    "code" => Dict("downsweep" => e.down, "upsweep" => e.up, "both" => e.both),   # the code as it ships (floor sign +1)
    # information: the floor sign −1 run 10's printout follows (the verdict's form until 2026-12-23)
    "code_floor_sign_minus1" => Dict(
        "downsweep" => e.floor_sign_minus1.down,
        "upsweep" => e.floor_sign_minus1.up,
        "both" => e.floor_sign_minus1.both,
    ),
    "pain" => Dict(
        "downsweep" => PAIN.FLIGHT10_PAIN_dB,
        "upsweep" => [r.up for r in t23],
        "both" => [r.both for r in t23],
    ),
    "measured" => [r.measured for r in t23],
    "measured_alt" => alt,   # the print's second measured estimate, H1 and H2 only
    "deck" => deck,
)
open(joinpath(HERE, "results.json"), "w") do io
    JSON3.pretty(io, out)
end
include(joinpath(HERE, "write_page.jl"))
write_page(joinpath(HERE, "results.json"), joinpath(HERE, "index.html"))
println("$(res.verdict): $(res.reason)  ($(round(time() - t0; digits = 0)) s)")
println("wrote results.json and index.html")
