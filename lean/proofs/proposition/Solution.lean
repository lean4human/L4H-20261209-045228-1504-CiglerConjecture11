-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.CatalanPowerHankel.CiglerEleven

open D5.S3.Combinatorics.CatalanPowerHankel

private theorem ciglerConjecture11_equiv :
    wishpool_target_prop ↔ CiglerElevenDefs.claim :=
  Iff.rfl

theorem wishpool_solution : wishpool_target_prop :=
  ciglerConjecture11_equiv.mpr CiglerEleven.result
