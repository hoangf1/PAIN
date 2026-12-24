"""
Blocking factor F(γ) — NASA-CR-3813 Eq. (43), Magliozzi empirical curve.

Flowchart / CR-3813:
  F(γ) = 10^[0.3 − 0.000224 · e^(0.08 γ)]   (γ in degrees)

Blocked amplitude: A_bl = F · A_ff. Free-field phase is unchanged.

Variants (`BlockingVariant`):
- **R1** — full Eq. (43); max ≈ 6 dB (original programmed PAIN). Past γ = 90° the printed formula turns into an
  attenuation (−49.5 dB at 117.8°); CR-3813 p. 31 describes the curve as an increase and CR-172428 p. 68 reads it as
  falling "finally to zero at 90°", with no meaning past 90°, so R1 is held at F = 1 there (Q95, Phase 118d).
- **R2** — CR-172428 §5.3.2: multiply Eq. (43) amplitude ratio by 0.8
  (max increase ≈ 4 dB). Floor at 1 so grazing angles do not go below free-field:
  F_R2 = max(1, 0.8 · F_R1).

Validation gate: R1 ΔL = 20 log₁₀ F within **0.06 dB** of CR-172428 p.68
narrative values (see `BLOCKING_P68_CHECKPOINTS`).
"""

@enum BlockingVariant R1 R2

"""Amplitude ratio F(γ). γ in degrees. The constants of Eq. (43), the R2 factor and the floor are `pain_settings()`
fields (Phase 127; defaults 0.3, 0.000224, 0.08, 0.8, 1)."""
function blocking_factor(γ_deg::Real; variant::BlockingVariant = R1)
    variant === R2 || _note_method!(:blocking, variant)   # the run path ships R2 (`run_pain_pipeline`)
    γ = float(γ_deg)
    s = pain_settings()
    F = 10.0^(s.block_c1 - s.block_c2 * exp(s.block_c3 * γ))
    variant === R1 && return max(s.block_floor, F)
    return max(s.block_floor, s.block_r2_scale * F)
end

"""SPL increase ΔL = 20 log₁₀ F [dB]."""
delta_L_blocking_dB(γ_deg::Real; variant::BlockingVariant = R1) = 20.0 * log10(blocking_factor(γ_deg; variant))

"""Apply blocking to free-field amplitude; phase unchanged."""
blocked_amplitude(A_ff::Real, γ_deg::Real; variant::BlockingVariant = R1) =
    blocking_factor(γ_deg; variant) * float(A_ff)

"""CR-172428 p.68 narrative checkpoints for R1: (γ_deg, ΔL_dB)."""
const BLOCKING_P68_CHECKPOINTS = ((0.0, 6.0), (50.0, 5.75), (60.0, 5.4), (70.0, 4.75), (80.0, 3.3), (90.0, 0.0))
