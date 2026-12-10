import ISDE

                                                                     
                                                                        
                                                                               

namespace ISDE.StatementAudit

section PrincipalStatements

open Filter MeasureTheory
open scoped Topology
open ISDE

#print axioms ISDE.theorem1_3
#print axioms ISDE.theorem1_4
#print axioms ISDE.theorem1_7
#print axioms ISDE.theorem1_9
#print axioms ISDE.Finite.finiteSystemExists
#print axioms ISDE.besselEquilibriumExists
#print axioms ISDE.theorem4_3
#print axioms ISDE.theorem4_5_strict_start
#print axioms ISDE.ae_exactMass_positive_of_isScalingLimit_all_starts
#print axioms ISDE.theorem4_9
#print axioms ISDE.projectedMarkov_of_initialExact

example (η : ℝ) : ∃! P : MarkovSemigroup OmegaPlus,
    IsFeller P ∧ ∃ Q : PathFamily P, IsScalingLimit (ISDE.Finite.canonicalFiniteSystem η) Q :=
  ISDE.theorem1_3 η (ISDE.Finite.canonicalFiniteSystem η)

example (η : ℝ) (P : MarkovSemigroup OmegaPlus) (Q : PathFamily P)
    (hF : IsFeller P) (hScale : IsScalingLimit (ISDE.Finite.canonicalFiniteSystem η) Q)
    (a : OmegaPlus) (ha : IsStrict (particles a)) :
    ∃! b : OmegaPlus, particles b = particles a ∧
      (∀ᵐ p ∂(projectedLaw (pointLaw Q b)).toMeasure, Continuous (fun t : Time => mass (p t))) := by
  refine ⟨exactLift a, ⟨particles_exactLift a, ?_⟩, ?_⟩
  · exact ((ISDE.theorem1_4 η _ P Q hF hScale (exactLift a)
       (by simpa only [particles_exactLift] using ha)).2.2.1).mpr (massIsExact_exactLift a)
  · intro b hb
    have hbs : IsStrict (particles b) := hb.1.symm ▸ ha
    have hExact := ((ISDE.theorem1_4 η _ P Q hF hScale b hbs).2.2.1).mp hb.2
    exact eq_exactLift_of_massIsExact hb.1 hExact

example (η : ℝ) (hη : -1 < η) (P : MarkovSemigroup OmegaPlus) (Q : PathFamily P)
    (hF : IsFeller P) (hScale : IsScalingLimit (ISDE.Finite.canonicalFiniteSystem η) Q) :
    let M := ISDE.inverseBesselEquilibrium η hη
    (∀ κ : ProbabilityMeasure OmegaPlus,
      Tendsto (fun t => timeLaw (pathLaw Q κ) t) atTop (𝓝 M.enhanced)) ∧
      IsInvariant P M.enhanced ∧
      ∀ μ : ProbabilityMeasure OmegaPlus, IsInvariant P μ → μ = M.enhanced :=
  ISDE.theorem1_7 η hη _ P Q hF hScale (ISDE.inverseBesselEquilibrium η hη)

example (η : ℝ) (hη : -1 < η) (P : MarkovSemigroup OmegaPlus) (Q : PathFamily P)
    (hF : IsFeller P) (hScale : IsScalingLimit (ISDE.Finite.canonicalFiniteSystem η) Q)
    (m : ProbabilityMeasure OmegaPlus)
    (hm : particleLaw m = (ISDE.inverseBesselEquilibrium η hη).inverseBessel) :
    let M := ISDE.inverseBesselEquilibrium η hη
    let ν := projectedLaw (pathLaw Q m)
    timeLaw ν 0 = M.inverseBessel ∧ IsISDELaw η ν ∧
      ((∀ t : Time, timeLaw ν t = M.inverseBessel) ↔ m = M.enhanced) :=
  ISDE.theorem1_9 η hη _ P Q hF hScale (ISDE.inverseBesselEquilibrium η hη) m hm

open OrbitalBeta.Draft OrbitalBeta.Foundations OrbitalBetaRandomEntire
open scoped BigOperators

example (a : Array) (ω : Omega)
    (ha : Tendsto (fun n => embedOrbitalRow n (a n)) atTop (𝓝 ω)) :
    TendstoLocallyUniformlyOn
      (fun n z => ∏ i : Fin (n+1), (1-z*((a n).val i:ℂ)/(n+1:ℕ)))
      (OV.E (toParameters ω)) atTop Set.univ := by
  have he : rowBoundary a = (fun n => embedOrbitalRow n (a n)) :=
    funext fun n => rowBoundary_eq_embedOrbitalRow a n
  have hz : OVLimit a ω := OVLimit_of_tendsto_rowBoundary (he.symm ▸ ha)
  have hp : normalizedRootProduct a =
      (fun n z => ∏ i : Fin (n+1), (1-z*((a n).val i:ℂ)/(n+1:ℕ))) :=
    funext fun n => funext fun z => normalizedRootProduct_eq a n z
  rw [← hp]
  exact tendstoLocallyUniformlyOn_normalizedRootProduct hz

example (η : ℝ) (hη : -1 < η) (P : MarkovSemigroup OmegaPlus) (Q : PathFamily P)
    (hScale : IsScalingLimit (ISDE.Finite.canonicalFiniteSystem η) Q)
    (m : ProbabilityMeasure OmegaPlus)
    (hne : m ≠ (ISDE.inverseBesselEquilibrium η hη).enhanced) :
    ∀ᶠ t in 𝓝 (0 : Time), 0 < t →
      timeLaw (projectedLaw (pathLaw Q m)) t ≠ (ISDE.inverseBesselEquilibrium η hη).inverseBessel := by
  let M := ISDE.inverseBesselEquilibrium η hη
  have ht0 : timeLaw (pathLaw Q m) 0 = m := timeLaw_zero_of_pathLaw Q m
  have hnear : ∀ᶠ t in 𝓝 (0 : Time), timeLaw (pathLaw Q m) t ∈ ({M.enhanced} : Set _ )ᶜ :=
    ((continuous_timeLaw (pathLaw Q m)).tendsto 0).eventually
      (isClosed_singleton.isOpen_compl.mem_nhds (by simpa [ht0, M] using hne))
  filter_upwards [hnear] with t hnear ht he
  apply hnear
  apply Set.mem_singleton_iff.mpr
  apply M.enhanced_unique
  exact ⟨ae_exactMass_timeLaw_of_isScalingLimit_all_starts _ Q hScale m t ht,
    (timeLaw_projectedLaw (pathLaw Q m) t).symm.trans he⟩

example (η : ℝ) (hη : -1 < η) (P : MarkovSemigroup OmegaPlus) (Q : PathFamily P)
    (hF : IsFeller P) (hScale : IsScalingLimit (ISDE.Finite.canonicalFiniteSystem η) Q)
    (m : ProbabilityMeasure OmegaPlus) :
    Tendsto (fun t => timeLaw (projectedLaw (pathLaw Q m)) t) atTop
      (𝓝 (ISDE.inverseBesselEquilibrium η hη).inverseBessel) := by
  let M := ISDE.inverseBesselEquilibrium η hη
  have hc : Continuous particleLaw := ProbabilityMeasure.continuous_map continuous_particles
  have h := (ISDE.theorem1_7 η hη _ P Q hF hScale M).1 m
  rw [← M.enhanced_spec.2]
  simpa only [Function.comp_def, timeLaw_projectedLaw] using (hc.tendsto M.enhanced).comp h

open ISDE.Finite

example (η : OV.Ensembles.ILParameter) :
    inverseLaguerreBoundaryHalfGramEquilibrium η.value η.admissible ≠
      nativeInverseLaguerrePositiveBoundary η :=
  halfGramBoundary_ne_native_of_description
    (fun n => complexDufresneInverseLaguerreAt η.value (n+1) (Nat.succ_pos n) η.admissible)
    (nativeInverseWishartBesselIdentification η)

end PrincipalStatements

section SignedBoundary

open MeasureTheory ProbabilityTheory OrbitalBeta OrbitalBeta.Draft OrbitalBeta.Foundations
open scoped ProbabilityTheory

theorem signedBoundaryMatrixSpectrum (k : ℕ) (w : Omega) :
    ((HuaPickrell.BoundaryMatrix.boundaryMatrixProbability k
      (HuaPickrell.OrbitalBoundary.boundaryHomeomorph w)).toMeasure).map
        HuaPickrell.BoundaryMatrix.spectrum = ISDE.boundaryDACorner k w := by
  change ((HuaPickrell.BoundaryMatrix.orbitalKernel (k+1) ∘ₘ
    (lawRowMarginals (HuaPickrell.OrbitalBoundary.betaBoundary.pure
      (HuaPickrell.OrbitalBoundary.boundaryHomeomorph.symm
        (HuaPickrell.OrbitalBoundary.boundaryHomeomorph w))) k :
          Measure (Row (k+1)))).map HuaPickrell.BoundaryMatrix.spectrum) = _
  rw [HuaPickrell.BoundaryMatrix.spectral_mixture_spectrum,
    Homeomorph.symm_apply_apply, ISDE.boundaryDACorner_apply]
  rfl

#print axioms signedBoundaryMatrixSpectrum

end SignedBoundary

section UniformApproximation

open Filter MeasureTheory OrbitalBeta OrbitalBeta.Draft OrbitalBeta.Foundations
open ISDE ISDE.Approximation
open scoped ContDiff ENNReal Topology

theorem wholeSpaceUniformApproximation (k : ℕ)
    (g : (Fin (k+1) → ℝ) → ℝ) (hg : ContDiff ℝ ∞ g) (hs : HasCompactSupport g)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ b : Row (n + (k+1)),
      ‖(∫ y, g y ∂rowPermutationSum (boundaryDACorner k (embedOrbitalRow (n+k) b))) -
        (∫ y, g y ∂rowPermutationSum (finiteDACorner k (n+k) (Nat.le_add_left k n) b))‖ < ε := by
  have hfac : 0 < ((k+1).factorial : ℝ) := by exact_mod_cast Nat.factorial_pos (k+1)
  have hi (μ : Measure (Row (k+1))) :
      (∫ y, g y ∂rowPermutationSum μ) =
        ((k+1).factorial : ℝ) * (∫ y, g y ∂symmetrizeRowMeasure μ) := by
    rw [symmetrizeRowMeasure, integral_smul_measure, ENNReal.toReal_inv, ENNReal.toReal_natCast,
      smul_eq_mul, ← mul_assoc, mul_inv_cancel₀ hfac.ne', one_mul]
  have hfinite := finiteDACornerSplineIdentity_of_window finiteOrderedWindowSplineIdentity
  have hboundary := boundaryDACornerSplineIdentity_of_gaussian gaussianBoundaryOrderedSplineIdentity
  filter_upwards [eventually_gt_atTop (0 : ℕ),
    eventually_uniform_boundary_splineDeterminant (k+1) hg hs (div_pos hε hfac)] with n hn hdet
  intro b
  rw [hi, hi, ← mul_sub, norm_mul, Real.norm_of_nonneg hfac.le,
    hboundary k _ g hg hs, hfinite k n hn _ g hg hs, finiteDiagonalLaw_embedOrbitalRow]
  exact (lt_div_iff₀' hfac).mp (hdet b.val)

#print axioms wholeSpaceUniformApproximation

end UniformApproximation

#print axioms ISDE.Finite.exists_closedParticleSolution_naturallyAdapted
#print axioms ISDE.Finite.ClosedParticleSolution.indistinguishable
#print axioms ISDE.Finite.IsFiniteLaw.toMeasure_eq_scaled_finiteMatrixSpectralPathKernel
#print axioms ISDE.Finite.proposition3_7
#print axioms ISDE.Finite.finiteMatrixEigenvalueSemigroup_intertwines
#print axioms ISDE.Approximation.tendsto_positiveDACorner_c0_norm_thetaOne
#print axioms ISDE.tendsto_finiteMatrixEmbeddedPathLaw_to_boundaryPath
#print axioms ISDE.proposition3_16
#print axioms ISDE.theorem5_1
#print axioms ISDE.theorem5_3


section PositivePathLimit

open Filter MeasureTheory ProbabilityTheory
open scoped ProbabilityTheory Topology ZeroAtInfty


/-- Theorem 2.31 for general positive finite dynamics, expressed as the
unique continuous Markov path law at the prescribed initial probability. -/
theorem existsUnique_positiveBoundaryPathLimit
    (P : ∀ n, MarkovSemigroup (WFin (n + 1)))
    (hP : ∀ n t, positiveDALink n ∘ₖ (P (n + 1)).kernel t =
      (P n).kernel t ∘ₖ positiveDALink n)
    (F : ∀ n, IsFeller (P n)) (Q : ∀ n, PathFamily (P n))
    (hCore : ∀ n, IsGeneratorCore (F n).operator (Finite.finiteSymmetricCoreTests (n + 1)))
    (ν : ∀ n, ProbabilityMeasure (WFin (n + 1))) {m : ProbabilityMeasure OmegaPlus}
    (hν : Tendsto (fun n => (ν n).map embedUnscaled) atTop (𝓝 m)) :
    let e := fun n => (⟨embedUnscaled, continuous_embedUnscaled⟩ : C(WFin (n + 1), OmegaPlus))
    ∃! μ : ProbabilityMeasure (Path OmegaPlus),
      Tendsto (embeddedFinitePathLaw Q e ν) atTop (𝓝 μ) ∧
      timeLaw μ 0 = m ∧ MarkovOnPathPast (positiveBoundarySemigroup P hP) μ.toMeasure := by
  let e := fun n => (⟨embedUnscaled, continuous_embedUnscaled⟩ : C(WFin (n + 1), OmegaPlus))
  let π := fun n => pullbackUnscaledCLM (Nat.succ_pos n)
  let boundaryFeller := positiveBoundarySemigroup_isFeller P hP F
  have hApprox : UniformSemigroupApproximation boundaryFeller F π := by
    intro f T ε hε
    exact eventually_uniform_semigroup_of_resolvent (π := π)
      boundaryFeller.norm_operator_apply_le (fun n => (F n).norm_operator_apply_le)
      boundaryFeller.continuous_operator (fun n => (F n).continuous_operator)
      boundaryFeller.operator_add (fun n => (F n).operator_add)
      boundaryFeller.operator_zero (fun n => (F n).operator_zero)
      (fun n => norm_pullbackUnscaled_le (Nat.succ_pos n))
      boundaryFeller.generatorResolvent_one (fun n => (F n).generatorResolvent_one)
      boundaryFeller.norm_generatorResolvent_one_apply_le
      (fun n => (F n).norm_generatorResolvent_one_apply_le)
      (positive_generator_resolvent_tendsto P hP F Approximation.finiteOrderedWindowSplineIdentity
        Approximation.gaussianBoundaryOrderedSplineIdentity _ hCore) f T hε
  obtain ⟨μ, hLimit, hStart, hMarkov⟩ :=
    exists_embeddedFinitePathLimit_of_semigroupApproximation boundaryFeller F Q e π
      (fun _ _ _ => rfl) hApprox ν hν
  exact ⟨μ, ⟨hLimit, hStart, hMarkov⟩, fun ρ hρ =>
    pathProbability_eq_of_markovOnPathPast boundaryFeller hρ.2.2 hMarkov (hρ.2.1.trans hStart.symm)⟩

#print axioms existsUnique_positiveBoundaryPathLimit

end PositivePathLimit


section MatrixCorners

open MeasureTheory ProbabilityTheory OV OV.MatrixModel
open scoped ProbabilityTheory

-- The OV matrix classification uses the subtype measurable-space instance.
-- Use that instance locally for this standalone receiving check.
attribute [-instance] HuaPickrell.instMeasurableSpaceHermitian

private theorem cornerSpectrum {n : ℕ} (μ : Measure (Hermitian (n + 2)))
    [IsProbabilityMeasure μ] (hμ : UnitarilyInvariant μ) :
    (μ.map (restrict (Nat.le_succ (n + 1)))).map eigenvalues =
      Orbital.dixonAndersonKernel (n + 1) 1 (by norm_num) ∘ₘ (μ.map eigenvalues) := by
  calc
    _ = ((matrixOrbitalKernel (n + 2) ∘ₘ μ.map eigenvalues).map
          (restrict (Nat.le_succ (n + 1)))).map eigenvalues := by
        rw [invariant_eq_spectral_mixture μ hμ]
    _ = _ := by rw [spectralMixture_compression, spectral_mixture_spectrum]

/-- Proposition 3.10, expressed with the one-time laws of the two
processes at times zero and t. -/
theorem spectrumIntertwinesOfMatrixCorners (n : ℕ)
    (x : Tuple (n + 2))
    (P : Kernel (Tuple (n + 1)) (Tuple (n + 1)))
    (Q : Kernel (Tuple (n + 2)) (Tuple (n + 2)))
    (μ₀ μ : Measure (Hermitian (n + 2))) [IsProbabilityMeasure μ₀] [IsProbabilityMeasure μ]
    (ν₀ ν : Measure (Hermitian (n + 1)))
    (hInvariant₀ : UnitarilyInvariant μ₀) (hInvariant : UnitarilyInvariant μ)
    (hCorner₀ : μ₀.map (restrict (Nat.le_succ (n + 1))) = ν₀)
    (hCorner : μ.map (restrict (Nat.le_succ (n + 1))) = ν)
    (hInitial : μ₀.map eigenvalues = Measure.dirac x)
    (hUpper : μ.map eigenvalues = Q x)
    (hLower : ν.map eigenvalues = P ∘ₘ ν₀.map eigenvalues) :
    (Orbital.dixonAndersonKernel (n + 1) 1 (by norm_num) ∘ₖ Q) x =
      (P ∘ₖ Orbital.dixonAndersonKernel (n + 1) 1 (by norm_num)) x := by
  have h₀ := cornerSpectrum μ₀ hInvariant₀
  have h₁ := cornerSpectrum μ hInvariant
  rw [hCorner₀, hInitial] at h₀
  rw [hCorner, hUpper, hLower] at h₁
  change ν₀.map eigenvalues =
    (Measure.dirac x).bind (Orbital.dixonAndersonKernel (n + 1) 1 (by norm_num)) at h₀
  rw [Measure.dirac_bind (Kernel.measurable _)] at h₀
  change Orbital.dixonAndersonKernel (n + 1) 1 (by norm_num) ∘ₘ Q x =
    P ∘ₘ Orbital.dixonAndersonKernel (n + 1) 1 (by norm_num) x
  rw [← h₀]
  exact h₁.symm

#print axioms spectrumIntertwinesOfMatrixCorners

end MatrixCorners

end ISDE.StatementAudit
