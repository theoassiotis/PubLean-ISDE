import ISDE.Theorem1_3
import ISDE.Characteristic.CanonicalResidualDrivers
import ISDE.InverseBesselEquilibrium
import ISDE.Intertwiners.HuaPickrellBoundaryPaths

                                                                    
                                                                   

open Filter MeasureTheory ProbabilityTheory Set
open scoped ProbabilityTheory Topology

namespace ISDE.ComparatorChecks

open OrbitalBeta.Draft

theorem theorem1_3 :
  ∀ (η : ℝ) (F : FiniteSystem η), ∃! P : MarkovSemigroup OmegaPlus,
    IsFeller P ∧ ∃ Q : PathFamily P, IsScalingLimit F Q := ISDE.theorem1_3

theorem theorem1_4 :
  ∀ (η : ℝ) (F : FiniteSystem η) (P : MarkovSemigroup OmegaPlus) (Q : PathFamily P),
    IsFeller P → IsScalingLimit F Q →
    ∀ a : OmegaPlus, IsStrict (particles a) →
      let ν := projectedLaw (pointLaw Q a)
      IsISDELaw η ν ∧
      (∀ b : OmegaPlus, particles b = particles a → gamma b ≠ gamma a →
        projectedLaw (pointLaw Q b) ≠ ν) ∧
      ((∀ᵐ p ∂(ν : Measure (Path WPlus)), Continuous (fun t : Time => mass (p t))) ↔ MassIsExact a) ∧
      (MassIsExact a → HasProjectedMarkovProperty ν) := ISDE.theorem1_4

theorem theorem1_7 :
  ∀ (η : ℝ), -1 < η →
    ∀ (F : FiniteSystem η) (P : MarkovSemigroup OmegaPlus) (Q : PathFamily P),
      IsFeller P → IsScalingLimit F Q → ∀ M : BesselEquilibrium η,
        (∀ κ : ProbabilityMeasure OmegaPlus,
          Tendsto (fun t => timeLaw (pathLaw Q κ) t) atTop (𝓝 M.enhanced)) ∧
        IsInvariant P M.enhanced ∧
        ∀ μ : ProbabilityMeasure OmegaPlus, IsInvariant P μ → μ = M.enhanced := ISDE.theorem1_7

theorem theorem1_9 :
  ∀ (η : ℝ), -1 < η →
    ∀ (F : FiniteSystem η) (P : MarkovSemigroup OmegaPlus) (Q : PathFamily P),
      IsFeller P → IsScalingLimit F Q → ∀ (M : BesselEquilibrium η)
        (m : ProbabilityMeasure OmegaPlus), particleLaw m = M.inverseBessel →
          let ν := projectedLaw (pathLaw Q m)
          timeLaw ν 0 = M.inverseBessel ∧ IsISDELaw η ν ∧
            ((∀ t : Time, timeLaw ν t = M.inverseBessel) ↔ m = M.enhanced) := ISDE.theorem1_9

theorem theorem5_1 :
  ∀ s : ℂ,
    (∀ n t, OrbitalBeta.dixonAnderson (.finite Approximation.thetaOne) n ∘ₖ
      (huaPickrellFiniteSemigroup s (n + 1)).kernel t =
        (huaPickrellFiniteSemigroup s n).kernel t ∘ₖ
          OrbitalBeta.dixonAnderson (.finite Approximation.thetaOne) n) ∧
    ∃ P : MarkovSemigroup Omega, IsFeller P ∧
      (∀ n t, boundaryDACorner n ∘ₖ P.kernel t =
        (huaPickrellFiniteSemigroup s n).kernel t ∘ₖ boundaryDACorner n) ∧
      (∀ P' : MarkovSemigroup Omega, IsFeller P' →
        (∀ n t, boundaryDACorner n ∘ₖ P'.kernel t =
          (huaPickrellFiniteSemigroup s n).kernel t ∘ₖ boundaryDACorner n) → P' = P) ∧
      Nonempty (PathFamily P) ∧
      ∀ hs : (-1 / 2 : ℝ) < s.re, ∃ μ : ProbabilityMeasure Omega,
        (∀ n, boundaryDACorner n ∘ₘ (μ : Measure Omega) =
          (huaPickrellSignedRow s hs n : Measure (Row (n + 1)))) ∧
        P.IsInvariant μ ∧ (∀ ν : ProbabilityMeasure Omega, P.IsInvariant ν → ν = μ) ∧
        ∀ ν : ProbabilityMeasure Omega, (∀ n, boundaryDACorner n ∘ₘ (ν : Measure Omega) =
          (huaPickrellSignedRow s hs n : Measure (Row (n + 1)))) → ν = μ := ISDE.theorem5_1

theorem theorem5_3 :
  ∀ s : ℂ, ∃ Q : PathFamily (huaPickrellBoundarySemigroup s),
    (∀ (ω : Omega) (x : ∀ n, Row (n + 1)),
      Tendsto (fun n => embedOrbitalRow n (x n)) atTop (𝓝 ω) →
      let ν := fun n => (pointLaw (huaPickrellFinitePathFamily s n) (x n)).map
        (fun p => (⟨embedOrbitalRow n, continuous_embedOrbitalRow n⟩ : C(Row (n + 1), Omega)).comp p)
      let μ := pointLaw Q ω
      Tendsto ν atTop (𝓝 μ) ∧ ∃ c : ProbabilityMeasure ((ℕ → Path Omega) × Path Omega),
        (∀ n, c.map (fun p => p.1 n) = ν n) ∧ c.map Prod.snd = μ ∧
        ∀ᵐ p ∂c.toMeasure, ∀ T : Time,
          Tendsto (fun n => sSup ((fun t => orbitalCubicDistance (p.1 n t) (p.2 t)) '' Icc 0 T))
            atTop (𝓝 0)) ∧
    ∀ (hs : (-1 / 2 : ℝ) < s.re) (ρ : ProbabilityMeasure Omega),
      Tendsto (fun t => timeLaw (pathLaw Q ρ) t) atTop (𝓝 (huaPickrellBoundaryEquilibrium s hs)) := ISDE.theorem5_3

theorem finiteSystemExists :
  ∀ η : ℝ, Nonempty (FiniteSystem η) := ISDE.Finite.finiteSystemExists

theorem besselEquilibriumExists :
  ∀ η : ℝ, -1 < η → Nonempty (BesselEquilibrium η) := ISDE.besselEquilibriumExists

end ISDE.ComparatorChecks
