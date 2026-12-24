# Unit tests: src/case_short_names.jl (2026-12-22). Every case has one short display name, no two cases share one, each
# follows SOURCE_VARIABLE[_QUALIFIER…]_REFERENCE with parts from the lists, a qualifier only where the plain name would be
# shared, every listed part is used, and docs/validation/CASE_ID_GLOSSARY.md lists exactly these names.
@testset "short display names of the cases" begin
    ids = union(keys(PAIN.CASE_INFO), keys(PAIN.VALIDATION_CASES))
    @test Set(keys(PAIN.CASE_SHORT_NAMES)) == Set(ids)                      # every case, and no retired one
    names = collect(values(PAIN.CASE_SHORT_NAMES))
    @test allunique(names)
    parts = Dict(s => PAIN.short_name_parts(s) for s in names)
    @test all(p -> p !== nothing, values(parts))
    plain(p) = p.source * "_" * p.variable * "_" * p.reference
    nplain = Dict{String,Int}()
    foreach(p -> nplain[plain(p)] = get(nplain, plain(p), 0) + 1, values(parts))
    @test all(p -> isempty(p.qualifiers) || nplain[plain(p)] >= 2, values(parts))
    used(list, f) = all(k -> any(p -> k in f(p), values(parts)), first.(list))
    @test used(PAIN.SHORT_NAME_SOURCES, p -> (p.source,))
    @test used(PAIN.SHORT_NAME_VARIABLES, p -> (p.variable,))
    @test used(PAIN.SHORT_NAME_QUALIFIERS, p -> p.qualifiers)
    @test used(PAIN.SHORT_NAME_REFERENCES, p -> (p.reference,))
    # the author's example (2026-12-22) and the fallback for a name not in the list
    @test PAIN.case_short_name("CR3813_CABIN_MODES_VS_TABLEC1") == "CR3813_CABIN_MODES_PAIN"
    @test PAIN.case_short_name("NOT_A_CASE") == "NOT_A_CASE"
    p = PAIN.short_name_parts("CR172428_CABIN_ETA_ETAT2_BAND_PAIN")
    @test p == (; source = "CR172428", variable = "CABIN_ETA", qualifiers = ["ETAT2", "BAND"], reference = "PAIN")
    @test PAIN.short_name_parts("CR3813_TRIM_INPUT_CHECK").variable == "TRIM_INPUT"    # the longest variable that fits
    @test PAIN.short_name_parts("NASA_INT_SPL_MEAS") === nothing                       # not a listed source
    @test PAIN.short_name_parts("CR3813_INT_SPL_XYZ_MEAS") === nothing                 # not a listed qualifier
    @test PAIN.short_name_parts("CR3813_MEAS") === nothing
    # the glossary lists exactly these names and parts
    md = PAIN.short_name_markdown()
    @test occursin("| `CR3813_CABIN_MODES_PAIN` | `CR3813_CABIN_MODES_VS_TABLEC1` |", md)
    glossary = read(joinpath(pkgdir(PAIN), "..", "docs", "validation", "CASE_ID_GLOSSARY.md"), String)
    @test occursin(md, replace(glossary, "\r\n" => "\n"))
    # the window and the chart show the short name
    rows = PAIN.coverage_rows()
    @test all(r -> r.short == PAIN.case_short_name(r.id), rows)
    @test occursin("\"short\":\"CR3813_CABIN_MODES_PAIN\"", PAIN.coverage_json())
    @test PAIN.JSON3.read(PAIN.case_info_json("CR3813_CABIN_MODES_VS_TABLEC1")).short == "CR3813_CABIN_MODES_PAIN"
end
