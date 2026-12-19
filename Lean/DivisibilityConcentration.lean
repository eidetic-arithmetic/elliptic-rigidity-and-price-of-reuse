import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.NumberTheory.ZetaValues
import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic

namespace PrimeReuseAndUniversalProbes

open Real Finset BigOperators

noncomputable section

section Stage2

/-- Harmonic zeta partial sum `B_k = ∑_{j=1}^k j⁻²`. -/
def B_harm (k : ℕ) : ℝ :=
  ∑ j ∈ Finset.Icc 1 k, (1 : ℝ) / (j : ℝ) ^ 2

/-- Generalized `s`-harmonic partial sum `B_s(k) = ∑_{j=1}^k j⁻ˢ`. -/
def B_gen (s : ℝ) (k : ℕ) : ℝ :=
  ∑ j ∈ Finset.Icc 1 k, ((j : ℝ) ^ s)⁻¹

/-- Generalized Jordan totient `J_s(d) = dˢ ∏_{p ∣ d} (1 - p⁻ˢ)`. -/
def J_gen (s : ℝ) (d : ℕ) : ℝ :=
  (d : ℝ) ^ s * ∏ p ∈ d.primeFactors, (1 - ((p : ℝ) ^ s)⁻¹)

/-- Classical Jordan totient `J₂(d) = d² ∏_{p ∣ d} (1 - p⁻²)`. -/
def J2 (d : ℕ) : ℝ :=
  (d : ℝ) ^ 2 * ∏ p ∈ d.primeFactors, (1 - (1 : ℝ) / (p : ℝ) ^ 2)

lemma J_gen_two (d : ℕ) : J_gen 2 d = J2 d := by
  unfold J_gen J2
  simp [one_div]

lemma B_gen_two (k : ℕ) : B_gen 2 k = B_harm k := by
  unfold B_gen B_harm
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Real.rpow_two, one_div]

lemma B_harm_pos {k : ℕ} (hk : 1 ≤ k) : 0 < B_harm k := by
  unfold B_harm
  refine Finset.sum_pos (fun j hj => ?_) ⟨1, Finset.mem_Icc.mpr ⟨le_rfl, hk⟩⟩
  have hj1 : (1 : ℝ) ≤ j := by exact_mod_cast (Finset.mem_Icc.mp hj).1
  positivity

lemma J_gen_pos {s : ℝ} (hs : 0 < s) {d : ℕ} (hd : 0 < d) : 0 < J_gen s d := by
  unfold J_gen
  apply mul_pos
  · exact Real.rpow_pos_of_pos (Nat.cast_pos.mpr hd) s
  · refine Finset.prod_pos fun p hp => ?_
    have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast (Nat.prime_of_mem_primeFactors hp).two_le
    have hgt : (1 : ℝ) < (p : ℝ) ^ s := Real.one_lt_rpow (by linarith) hs
    have hlt : ((p : ℝ) ^ s)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hgt
    linarith

lemma J2_pos {d : ℕ} (hd : 0 < d) : 0 < J2 d := by
  rw [← J_gen_two]
  exact J_gen_pos (by norm_num) hd

lemma J_gen_one (s : ℝ) : J_gen s 1 = 1 := by
  unfold J_gen; simp

lemma J_gen_prime_pow {s : ℝ} {p k : ℕ} (hp : p.Prime) (hk : 1 ≤ k) :
    J_gen s (p ^ k) = (p : ℝ) ^ (k * s) * (1 - ((p : ℝ) ^ s)⁻¹) := by
  unfold J_gen
  rw [Nat.primeFactors_pow p (by omega), hp.primeFactors, Finset.prod_singleton]
  have hp0 : (0 : ℝ) ≤ p := Nat.cast_nonneg p
  rw [Nat.cast_pow, ← Real.rpow_natCast, ← Real.rpow_mul hp0]

lemma J_gen_mul_coprime {s : ℝ} {a b : ℕ} (hab : Nat.Coprime a b) :
    J_gen s (a * b) = J_gen s a * J_gen s b := by
  unfold J_gen
  rw [Nat.cast_mul, Real.mul_rpow (Nat.cast_nonneg a) (Nat.cast_nonneg b),
    hab.primeFactors_mul, Finset.prod_union hab.disjoint_primeFactors]
  ring

/-- **Lemma 2.1 (Divisor-Sum Identity `∑_{d ∣ n} J_s(d) = nˢ`).** -/
theorem sum_divisors_J_gen {s : ℝ} (_hs : 0 < s) :
    ∀ n : ℕ, 0 < n → ∑ d ∈ n.divisors, J_gen s d = (n : ℝ) ^ s := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro hn
    by_cases hn1 : n = 1
    · subst hn1; simp [J_gen_one]
    · set p := n.minFac
      have hp : p.Prime := Nat.minFac_prime hn1
      have hpdvd : p ∣ n := Nat.minFac_dvd n
      set k := n.factorization p
      have hk : 1 ≤ k := Nat.Prime.factorization_pos_of_dvd hp (by omega) hpdvd
      set m := n / p ^ k
      have hpk_dvd : p ^ k ∣ n := Nat.ordProj_dvd n p
      have hnm : p ^ k * m = n := Nat.mul_div_cancel' hpk_dvd
      have hp_pos : 0 < p := hp.pos
      have hpk_pos : 0 < p ^ k := pow_pos hp_pos k
      have hm_pos : 0 < m := Nat.div_pos (Nat.le_of_dvd hn hpk_dvd) hpk_pos
      have hcop : Nat.Coprime (p ^ k) m := by
        have hnot : ¬ (p ∣ m) := by
          intro hpm
          have hpk1 : p ^ (k + 1) ∣ n := by
            rw [← hnm, pow_succ]
            exact mul_dvd_mul_left (p ^ k) hpm
          have := (hp.pow_dvd_iff_le_factorization (by omega)).mp hpk1
          omega
        exact (hp.coprime_iff_not_dvd.mpr hnot).pow_left k
      have hm_lt : m < n := by
        have hpk_gt : 1 < p ^ k := one_lt_pow₀ hp.one_lt (by omega)
        nlinarith
      have hdiv_eq : n.divisors = Finset.image (fun x : ℕ × ℕ => x.1 * x.2)
          ((p ^ k).divisors ×ˢ m.divisors) := by
        rw [← hnm]
        ext d
        simp only [Nat.mem_divisors, Finset.mem_image, Finset.mem_product, Prod.exists]
        constructor
        · intro ⟨hdvd, _⟩
          have hd_eq : d = Nat.gcd d (p ^ k) * Nat.gcd d m :=
            ((Nat.Coprime.gcd_mul d hcop).symm.trans (Nat.gcd_eq_left hdvd)).symm
          refine ⟨Nat.gcd d (p ^ k), Nat.gcd d m, ⟨⟨Nat.gcd_dvd_right _ _, hpk_pos.ne'⟩,
            ⟨Nat.gcd_dvd_right _ _, hm_pos.ne'⟩⟩, hd_eq.symm⟩
        · rintro ⟨a, b, ⟨⟨ha, _⟩, ⟨hb, _⟩⟩, rfl⟩
          exact ⟨mul_dvd_mul ha hb, (mul_pos hpk_pos hm_pos).ne'⟩
      have hinj : Set.InjOn (fun x : ℕ × ℕ => x.1 * x.2)
          (((p ^ k).divisors ×ˢ m.divisors : Finset (ℕ × ℕ)) : Set (ℕ × ℕ)) := by
        rintro ⟨a₁, b₁⟩ h₁ ⟨a₂, b₂⟩ h₂ heq
        dsimp only at heq
        simp only [Finset.coe_product, Set.mem_prod, Finset.mem_coe, Nat.mem_divisors] at h₁ h₂
        have ha12 : a₁ = a₂ := by
          apply Nat.dvd_antisymm
          · have h1' : a₁ ∣ a₂ * b₂ := by rw [← heq]; exact dvd_mul_right a₁ b₁
            exact (hcop.coprime_dvd_left h₁.1.1 |>.coprime_dvd_right h₂.2.1).dvd_of_dvd_mul_right h1'
          · have h2' : a₂ ∣ a₁ * b₁ := by rw [heq]; exact dvd_mul_right a₂ b₂
            exact (hcop.coprime_dvd_left h₂.1.1 |>.coprime_dvd_right h₁.2.1).dvd_of_dvd_mul_right h2'
        subst ha12
        have ha_pos : 0 < a₁ := Nat.pos_of_dvd_of_pos h₁.1.1 hpk_pos
        exact Prod.ext rfl (Nat.eq_of_mul_eq_mul_left ha_pos heq)
      rw [hdiv_eq, Finset.sum_image hinj, Finset.sum_product]
      have hsplit : ∑ a ∈ (p ^ k).divisors, ∑ b ∈ m.divisors, J_gen s (a * b) =
          (∑ a ∈ (p ^ k).divisors, J_gen s a) * (∑ b ∈ m.divisors, J_gen s b) := by
        rw [Finset.sum_mul]
        refine Finset.sum_congr rfl fun a ha => ?_
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun b hb => ?_
        exact J_gen_mul_coprime (hcop.coprime_dvd_left (Nat.dvd_of_mem_divisors ha) |>.coprime_dvd_right
          (Nat.dvd_of_mem_divisors hb))
      rw [hsplit, ih m hm_lt hm_pos]
      have hpk_sum : ∑ a ∈ (p ^ k).divisors, J_gen s a = ((p ^ k : ℕ) : ℝ) ^ s := by
        rw [Nat.divisors_prime_pow hp, Finset.sum_map]
        simp only [Function.Embedding.coeFn_mk]
        have htele : ∀ r : ℕ, ∑ i ∈ Finset.range (r + 1), J_gen s (p ^ i) = ((p : ℝ) ^ s) ^ r := by
          intro r
          induction r with
          | zero => simp [J_gen_one]
          | succ r ihr =>
            rw [Finset.sum_range_succ, ihr, J_gen_prime_pow hp (by omega)]
            have hp0 : (0 : ℝ) < (p : ℝ) ^ s := Real.rpow_pos_of_pos (Nat.cast_pos.mpr hp.pos) s
            have hpow : (p : ℝ) ^ (((r + 1 : ℕ) : ℝ) * s) = ((p : ℝ) ^ s) ^ (r + 1) := by
              rw [mul_comm, Real.rpow_mul (Nat.cast_nonneg p), Real.rpow_natCast]
            rw [hpow, pow_succ]
            field_simp [ne_of_gt hp0]
            ring
        rw [htele k]
        rw [Nat.cast_pow, ← Real.rpow_natCast, ← Real.rpow_mul (Nat.cast_nonneg p),
          mul_comm, Real.rpow_mul (Nat.cast_nonneg p), Real.rpow_natCast]
      rw [hpk_sum, ← Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _), ← Nat.cast_mul, hnm]

/-- Corollary: `∑_{d ∣ n} J₂(d) = n²` for every `n ≥ 1`. -/
theorem sum_divisors_J2 {n : ℕ} (hn : 0 < n) :
    ∑ d ∈ n.divisors, J2 d = (n : ℝ) ^ 2 := by
  have h := sum_divisors_J_gen (s := 2) (by norm_num) n hn
  simpa [J_gen_two, Real.rpow_two] using h

/-- **Lemma 2.2 (Euler Product Bound `∏_{p ∈ S} (1 - p⁻²)⁻¹ ≤ π² / 6`).** -/
theorem euler_prod_inv_le_zeta_two (S : Finset ℕ) (hS : ∀ p ∈ S, p.Prime) :
    ∏ p ∈ S, (1 - (1 : ℝ) / (p : ℝ) ^ 2)⁻¹ ≤ Real.pi ^ 2 / 6 := by
  have hbound : ∀ M : ℕ, ∏ p ∈ S, (∑ e ∈ Finset.range (M + 1), ((1 : ℝ) / (p : ℝ) ^ 2) ^ e) ≤
      Real.pi ^ 2 / 6 := by
    intro M
    let f : (S → Fin (M + 1)) → ℕ := fun g => ∏ p : S, (p : ℕ) ^ (g p : ℕ)
    have hf_inj : Function.Injective f := by
      intro g₁ g₂ heq
      funext ⟨p, hp⟩
      apply Fin.ext
      have hp_prime : p.Prime := hS p hp
      have hfac : ∀ g : S → Fin (M + 1), (f g).factorization p = (g ⟨p, hp⟩ : ℕ) := by
        intro g
        dsimp [f]
        have hne : ∀ q ∈ S.attach, (q : ℕ) ^ (g q : ℕ) ≠ 0 := fun q _ =>
          pow_ne_zero _ (hS q.1 q.2).ne_zero
        have hfsum : ∀ (t : Finset S) (F : S → ℕ →₀ ℕ), (∑ q ∈ t, F q) p = ∑ q ∈ t, F q p := by
          intro t F
          induction t using Finset.induction_on with
          | empty => simp
          | @insert q s hqs ihs => rw [Finset.sum_insert hqs, Finsupp.add_apply, ihs, Finset.sum_insert hqs]
        rw [Nat.factorization_prod hne, hfsum]
        rw [Finset.sum_eq_single ⟨p, hp⟩]
        · rw [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul, hp_prime.factorization_self, mul_one]
        · intro q _ hqp
          rw [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul]
          have hq_prime : (q : ℕ).Prime := hS q.1 q.2
          have hne_pq : (q : ℕ) ≠ p := fun h => hqp (Subtype.ext h)
          rw [hq_prime.factorization, Finsupp.single_eq_of_ne hne_pq.symm, mul_zero]
        · intro h; exact absurd (Finset.mem_attach _ _) h
      have := congrArg (fun n => n.factorization p) heq
      rwa [hfac g₁, hfac g₂] at this
    have hprod_eq : ∏ p ∈ S, (∑ e ∈ Finset.range (M + 1), ((1 : ℝ) / (p : ℝ) ^ 2) ^ e) =
        ∑ g : S → Fin (M + 1), (1 : ℝ) / (f g : ℝ) ^ 2 := by
      have h1 : ∏ p ∈ S, (∑ e ∈ Finset.range (M + 1), ((1 : ℝ) / (p : ℝ) ^ 2) ^ e) =
          ∏ p : S, (∑ e : Fin (M + 1), ((1 : ℝ) / ((p : ℕ) : ℝ) ^ 2) ^ (e : ℕ)) := by
        rw [← Finset.prod_attach S]
        refine Finset.prod_congr rfl fun p _ => ?_
        rw [Fin.sum_univ_eq_sum_range (fun e => ((1 : ℝ) / ((p : ℕ) : ℝ) ^ 2) ^ e)]
      rw [h1, Fintype.prod_sum]
      refine Finset.sum_congr rfl fun g _ => ?_
      dsimp [f]
      rw [Nat.cast_prod, ← Finset.prod_pow, one_div, ← Finset.prod_inv_distrib]
      refine Finset.prod_congr rfl fun p _ => ?_
      rw [Nat.cast_pow, one_div, inv_pow, ← pow_mul, ← pow_mul, mul_comm]
    rw [hprod_eq]
    have hsum_img : ∑ g : S → Fin (M + 1), (1 : ℝ) / (f g : ℝ) ^ 2 =
        ∑ n ∈ Finset.univ.image f, (1 : ℝ) / (n : ℝ) ^ 2 := by
      rw [Finset.sum_image (fun x _ y _ h => hf_inj h)]
    rw [hsum_img]
    exact hasSum_zeta_two.summable.sum_le_tsum (Finset.univ.image f) (fun n _ => by positivity)
      |>.trans_eq hasSum_zeta_two.tsum_eq
  have htend : Filter.Tendsto
      (fun M : ℕ => ∏ p ∈ S, (∑ e ∈ Finset.range (M + 1), ((1 : ℝ) / (p : ℝ) ^ 2) ^ e))
      Filter.atTop (nhds (∏ p ∈ S, (1 - (1 : ℝ) / (p : ℝ) ^ 2)⁻¹)) := by
    have hpt : ∀ p ∈ S, Filter.Tendsto
        (fun M : ℕ => ∑ e ∈ Finset.range (M + 1), ((1 : ℝ) / (p : ℝ) ^ 2) ^ e)
        Filter.atTop (nhds ((1 - (1 : ℝ) / (p : ℝ) ^ 2)⁻¹)) := by
      intro p hp
      have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast (hS p hp).two_le
      have hlt : |(1 : ℝ) / (p : ℝ) ^ 2| < 1 := by
        rw [abs_of_nonneg (by positivity)]
        have : (4 : ℝ) ≤ (p : ℝ) ^ 2 := by nlinarith
        rw [div_lt_one (by positivity)]; linarith
      exact (hasSum_geometric_of_abs_lt_one hlt).tendsto_sum_nat.comp (Filter.tendsto_add_atTop_nat 1)
    clear hbound hS
    induction S using Finset.induction_on with
    | empty => simp
    | @insert p s hps ih =>
      simp only [Finset.prod_insert hps]
      exact (hpt p (Finset.mem_insert_self p s)).mul
        (ih fun q hq => hpt q (Finset.mem_insert_of_mem hq))
  exact le_of_tendsto htend (Filter.Eventually.of_forall hbound)

/-- **Lemma 2.3 (Pointwise Jordan Totient Lower Bound `J₂(d) ≥ (6 / π²) d²`).** -/
theorem J2_ge_six_div_pi_sq {d : ℕ} (_hd : 0 < d) :
    (6 / Real.pi ^ 2) * (d : ℝ) ^ 2 ≤ J2 d := by
  unfold J2
  have hpi : 0 < Real.pi ^ 2 := sq_pos_of_pos Real.pi_pos
  have hprod_pos : 0 < ∏ p ∈ d.primeFactors, (1 - (1 : ℝ) / (p : ℝ) ^ 2) := by
    refine Finset.prod_pos fun p hp => ?_
    have hp2 : (2 : ℝ) ≤ p := by exact_mod_cast (Nat.prime_of_mem_primeFactors hp).two_le
    have : (1 : ℝ) / (p : ℝ) ^ 2 < 1 := by rw [div_lt_one (by positivity)]; nlinarith
    linarith
  have hinv := euler_prod_inv_le_zeta_two d.primeFactors (fun p hp => Nat.prime_of_mem_primeFactors hp)
  rw [Finset.prod_inv_distrib] at hinv
  have hge : 6 / Real.pi ^ 2 ≤ ∏ p ∈ d.primeFactors, (1 - (1 : ℝ) / (p : ℝ) ^ 2) := by
    have h1 := (inv_le_comm₀ hprod_pos (by positivity)).mp hinv
    simpa [inv_div] using h1
  nlinarith [sq_nonneg (d : ℝ)]

/-- The union of all positive divisors of elements of a finite set `A ⊂ ℕ`. -/
def unionDivisors (A : Finset ℕ) : Finset ℕ :=
  A.biUnion Nat.divisors

/-- Generalized union divisor price `D_s(A) = ∑_{d ∈ unionDivisors A} J_s(d)`. -/
def unionPriceGen (s : ℝ) (A : Finset ℕ) : ℝ :=
  ∑ d ∈ unionDivisors A, J_gen s d

/-- Elliptic union divisor price `D(A) = ∑_{d ∈ unionDivisors A} J₂(d)`. -/
def unionPrice (A : Finset ℕ) : ℝ :=
  ∑ d ∈ unionDivisors A, J2 d

lemma unionPriceGen_two (A : Finset ℕ) : unionPriceGen 2 A = unionPrice A := by
  unfold unionPriceGen unionPrice
  refine Finset.sum_congr rfl fun d _ => J_gen_two d

/-- **Theorem 2.4 (Limiting `6 / π²` Union-Price Lower Bound, V1 §7).**
For every finite set `A` of positive integers, `D(A) ≥ (6 / π²) ∑_{n ∈ A} n²`. -/
theorem union_price_ge_six_div_pi_sq (A : Finset ℕ) (hA : ∀ n ∈ A, 0 < n) :
    (6 / Real.pi ^ 2) * ∑ n ∈ A, (n : ℝ) ^ 2 ≤ unionPrice A := by
  have hsub : A ⊆ unionDivisors A := by
    intro n hn
    exact Finset.mem_biUnion.mpr ⟨n, hn, Nat.mem_divisors.mpr ⟨dvd_rfl, (hA n hn).ne'⟩⟩
  have h1 : ∑ n ∈ A, J2 n ≤ unionPrice A :=
    Finset.sum_le_sum_of_subset_of_nonneg hsub fun d hd _ => by
      rcases Finset.mem_biUnion.mp hd with ⟨n, hn, hdn⟩
      exact le_of_lt (J2_pos (Nat.pos_of_dvd_of_pos (Nat.dvd_of_mem_divisors hdn) (hA n hn)))
  have h2 : (6 / Real.pi ^ 2) * ∑ n ∈ A, (n : ℝ) ^ 2 ≤ ∑ n ∈ A, J2 n := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun n hn => J2_ge_six_div_pi_sq (hA n hn)
  exact h2.trans h1

/-- **Theorem 2.5 (Sharpness on Full Divisor Sets `A = divisors N`, V1 §7).**
On `A = N.divisors`, `D(A) = N²` while `∑_{n ∈ A} n² = N² ∑_{d ∣ N} d⁻²`, approaching
`6 / π²` as `N` ranges through factorials. -/
theorem union_price_divisors_sharpness {N : ℕ} (hN : 0 < N) :
    unionPrice N.divisors = (N : ℝ) ^ 2 ∧
    ∑ n ∈ N.divisors, (n : ℝ) ^ 2 = (N : ℝ) ^ 2 * ∑ d ∈ N.divisors, (1 : ℝ) / (d : ℝ) ^ 2 := by
  have hunion : unionDivisors N.divisors = N.divisors := by
    ext d
    simp only [unionDivisors, Finset.mem_biUnion, Nat.mem_divisors]
    constructor
    · rintro ⟨n, ⟨hnN, hN0⟩, ⟨hdn, _⟩⟩
      exact ⟨hdn.trans hnN, hN0⟩
    · intro ⟨hdN, hN0⟩
      exact ⟨N, ⟨dvd_rfl, hN0⟩, ⟨hdN, hN0⟩⟩
  constructor
  · unfold unionPrice
    rw [hunion]
    exact sum_divisors_J2 hN
  · rw [Finset.mul_sum]
    have hbij : ∑ n ∈ N.divisors, (n : ℝ) ^ 2 =
        ∑ d ∈ N.divisors, ((N / d : ℕ) : ℝ) ^ 2 := by
      refine Finset.sum_bij (fun n _ => N / n) ?_ ?_ ?_ ?_
      · intro n hn
        exact Nat.mem_divisors.mpr ⟨Nat.div_dvd_of_dvd (Nat.dvd_of_mem_divisors hn), hN.ne'⟩
      · intro a ha b hb heq
        have haN := Nat.dvd_of_mem_divisors ha
        have hbN := Nat.dvd_of_mem_divisors hb
        have ha0 : 0 < a := Nat.pos_of_dvd_of_pos haN hN
        have hb0 : 0 < b := Nat.pos_of_dvd_of_pos hbN hN
        have h1 := Nat.mul_div_cancel' haN
        have h2 := Nat.mul_div_cancel' hbN
        rw [heq] at h1
        have hdiv_pos : 0 < N / b := Nat.div_pos (Nat.le_of_dvd hN hbN) hb0
        exact Nat.eq_of_mul_eq_mul_right hdiv_pos (h1.trans h2.symm)
      · intro d hd
        have hdN := Nat.dvd_of_mem_divisors hd
        refine ⟨N / d, Nat.mem_divisors.mpr ⟨Nat.div_dvd_of_dvd hdN, hN.ne'⟩, Nat.div_div_self hdN hN.ne'⟩
      · intro n hn
        have hnN := Nat.dvd_of_mem_divisors hn
        rw [Nat.div_div_self hnN hN.ne']
    rw [hbij]
    refine Finset.sum_congr rfl fun d hd => ?_
    have hdN := Nat.dvd_of_mem_divisors hd
    have hd0 : (d : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.pos_of_dvd_of_pos hdN hN).ne'
    rw [Nat.cast_div hdN hd0]
    field_simp [hd0]

/-! ### Finite-Prime-Induction Proof of the Divisibility Concentration Theorem (V9) -/

/-- A positive integer `x` is `P`-smooth if every prime dividing `x` lies in `P`. -/
def IsSmooth (P : Finset ℕ) (x : ℕ) : Prop :=
  0 < x ∧ ∀ p, p.Prime → p ∣ x → p ∈ P

/-- Dual divisor set of `M` relative to a common multiple `N`: `{N / m | m ∈ M}`. -/
def dualDivisors (N : ℕ) (M : Finset ℕ) : Finset ℕ :=
  M.image (fun m => N / m)

/-- Exact finite-level density `ρ_s(N, M) = N⁻ˢ · D_s({N / m | m ∈ M})`. -/
def smoothDensity (s : ℝ) (N : ℕ) (M : Finset ℕ) : ℝ :=
  ((N : ℝ) ^ s)⁻¹ * unionPriceGen s (dualDivisors N M)

/-- Helper: for any `k` distinct positive integers in `E`, `∑_{x ∈ E} x⁻ˢ ≤ B_s(k)`,
with equality iff `E = Icc 1 k`. -/
theorem sum_rpow_neg_le_B_gen {s : ℝ} (hs : 0 < s) (E : Finset ℕ) (hE : ∀ x ∈ E, 0 < x) :
    ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹ ≤ B_gen s E.card := by
  set k := E.card
  set I := Finset.Icc 1 k
  -- Split E into E ∩ I and E \ I; every element of E \ I exceeds k, while every element of I \ E is ≤ k.
  have hcard_eq : (E \ I).card = (I \ E).card := by
    have h1 := Finset.card_sdiff_add_card_inter E I
    have h2 := Finset.card_sdiff_add_card_inter I E
    rw [Finset.inter_comm] at h2
    have hI : I.card = k := by simp [I]
    omega
  have hdisjE : Disjoint (E ∩ I) (E \ I) :=
    Finset.disjoint_left.mpr fun x h1 h2 => (Finset.mem_sdiff.mp h2).2 (Finset.mem_inter.mp h1).2
  have hunionE : E ∩ I ∪ E \ I = E := by
    ext x; simp only [Finset.mem_union, Finset.mem_inter, Finset.mem_sdiff]; tauto
  have hdisjI : Disjoint (E ∩ I) (I \ E) :=
    Finset.disjoint_left.mpr fun x h1 h2 => (Finset.mem_sdiff.mp h2).2 (Finset.mem_inter.mp h1).1
  have hunionI : E ∩ I ∪ I \ E = I := by
    ext x; simp only [Finset.mem_union, Finset.mem_inter, Finset.mem_sdiff]; tauto
  have hsplitE : ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹ =
      ∑ x ∈ E ∩ I, ((x : ℝ) ^ s)⁻¹ + ∑ x ∈ E \ I, ((x : ℝ) ^ s)⁻¹ := by
    rw [← Finset.sum_union hdisjE, hunionE]
  have hsplitI : B_gen s k =
      ∑ x ∈ E ∩ I, ((x : ℝ) ^ s)⁻¹ + ∑ x ∈ I \ E, ((x : ℝ) ^ s)⁻¹ := by
    unfold B_gen
    rw [← Finset.sum_union hdisjI, hunionI]
  rw [hsplitE, hsplitI]
  have hdiff : ∑ x ∈ E \ I, ((x : ℝ) ^ s)⁻¹ ≤ ∑ x ∈ I \ E, ((x : ℝ) ^ s)⁻¹ := by
    by_cases hne : (E \ I).Nonempty
    · have hk1 : 1 ≤ k := by
        have hpos : 0 < (I \ E).card := by rw [← hcard_eq]; exact Finset.card_pos.mpr hne
        have : 0 < I.card := lt_of_lt_of_le hpos (Finset.card_le_card Finset.sdiff_subset)
        have hI : I.card = k := by simp [I]
        omega
      have h1 : ∑ x ∈ E \ I, ((x : ℝ) ^ s)⁻¹ ≤ ((E \ I).card : ℝ) * ((k : ℝ) ^ s)⁻¹ := by
        calc ∑ x ∈ E \ I, ((x : ℝ) ^ s)⁻¹
            ≤ ∑ _x ∈ E \ I, ((k : ℝ) ^ s)⁻¹ := by
              refine Finset.sum_le_sum fun x hx => ?_
              have hxE := (Finset.mem_sdiff.mp hx).1
              have hxI := (Finset.mem_sdiff.mp hx).2
              have hx_gt : k < x := by
                have := hE x hxE
                simp only [I, Finset.mem_Icc, not_and, not_le] at hxI
                exact hxI this
              exact inv_anti₀ (Real.rpow_pos_of_pos (by exact_mod_cast hk1) s)
                (Real.rpow_le_rpow (by positivity) (by exact_mod_cast le_of_lt hx_gt) (le_of_lt hs))
          _ = ((E \ I).card : ℝ) * ((k : ℝ) ^ s)⁻¹ := by
              rw [Finset.sum_const, nsmul_eq_mul]
      have h2 : ((I \ E).card : ℝ) * ((k : ℝ) ^ s)⁻¹ ≤ ∑ x ∈ I \ E, ((x : ℝ) ^ s)⁻¹ := by
        calc ((I \ E).card : ℝ) * ((k : ℝ) ^ s)⁻¹
            = ∑ _x ∈ I \ E, ((k : ℝ) ^ s)⁻¹ := by rw [Finset.sum_const, nsmul_eq_mul]
          _ ≤ ∑ x ∈ I \ E, ((x : ℝ) ^ s)⁻¹ := by
              refine Finset.sum_le_sum fun x hx => ?_
              have hxI := Finset.mem_Icc.mp (Finset.mem_sdiff.mp hx).1
              exact inv_anti₀ (Real.rpow_pos_of_pos (by exact_mod_cast hxI.1) s)
                (Real.rpow_le_rpow (by positivity) (by exact_mod_cast hxI.2) (le_of_lt hs))
      rw [hcard_eq] at h1
      exact h1.trans h2
    · rw [Finset.not_nonempty_iff_eq_empty] at hne
      have hne' : I \ E = ∅ := Finset.card_eq_zero.mp (by rw [← hcard_eq, hne, Finset.card_empty])
      simp [hne, hne']
  linarith

/-- Strict equality characterization for `sum_rpow_neg_le_B_gen`:
`∑_{x ∈ E} x⁻ˢ = B_s(|E|)` iff `E = Icc 1 |E|`. -/
theorem sum_rpow_neg_eq_B_gen_iff {s : ℝ} (hs : 0 < s) (E : Finset ℕ) (hE : ∀ x ∈ E, 0 < x) :
    ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹ = B_gen s E.card ↔ E = Finset.Icc 1 E.card := by
  constructor
  · intro heq
    set k := E.card
    set I := Finset.Icc 1 k
    by_contra hne
    have hcard_eq : (E \ I).card = (I \ E).card := by
      have h1 := Finset.card_sdiff_add_card_inter E I
      have h2 := Finset.card_sdiff_add_card_inter I E
      rw [Finset.inter_comm] at h2
      have hI : I.card = k := by simp [I]
      omega
    have hnonempty : (E \ I).Nonempty := by
      by_contra hempty
      rw [Finset.not_nonempty_iff_eq_empty, Finset.sdiff_eq_empty_iff_subset] at hempty
      have hI : I.card = k := by simp [I]
      exact hne (Finset.eq_of_subset_of_card_le hempty (by omega))
    have hk1 : 1 ≤ k := by
      have hpos : 0 < (I \ E).card := by rw [← hcard_eq]; exact Finset.card_pos.mpr hnonempty
      have : 0 < I.card := lt_of_lt_of_le hpos (Finset.card_le_card Finset.sdiff_subset)
      have hI : I.card = k := by simp [I]
      omega
    have h1 : ∑ x ∈ E \ I, ((x : ℝ) ^ s)⁻¹ < ((E \ I).card : ℝ) * ((k : ℝ) ^ s)⁻¹ := by
      calc ∑ x ∈ E \ I, ((x : ℝ) ^ s)⁻¹
          < ∑ _x ∈ E \ I, ((k : ℝ) ^ s)⁻¹ := by
            refine Finset.sum_lt_sum_of_nonempty hnonempty fun x hx => ?_
            have hxE := (Finset.mem_sdiff.mp hx).1
            have hxI := (Finset.mem_sdiff.mp hx).2
            have hx_gt : k < x := by
              have := hE x hxE
              simp only [I, Finset.mem_Icc, not_and, not_le] at hxI
              exact hxI this
            exact inv_strictAnti₀ (Real.rpow_pos_of_pos (by exact_mod_cast hk1) s)
              (Real.rpow_lt_rpow (by positivity) (by exact_mod_cast hx_gt) hs)
        _ = ((E \ I).card : ℝ) * ((k : ℝ) ^ s)⁻¹ := by rw [Finset.sum_const, nsmul_eq_mul]
    have h2 : ((I \ E).card : ℝ) * ((k : ℝ) ^ s)⁻¹ ≤ ∑ x ∈ I \ E, ((x : ℝ) ^ s)⁻¹ := by
      calc ((I \ E).card : ℝ) * ((k : ℝ) ^ s)⁻¹
          = ∑ _x ∈ I \ E, ((k : ℝ) ^ s)⁻¹ := by rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ ∑ x ∈ I \ E, ((x : ℝ) ^ s)⁻¹ := by
            refine Finset.sum_le_sum fun x hx => ?_
            have hxI := Finset.mem_Icc.mp (Finset.mem_sdiff.mp hx).1
            exact inv_anti₀ (Real.rpow_pos_of_pos (by exact_mod_cast hxI.1) s)
              (Real.rpow_le_rpow (by positivity) (by exact_mod_cast hxI.2) (le_of_lt hs))
    rw [hcard_eq] at h1
    have hdisjE : Disjoint (E ∩ I) (E \ I) :=
      Finset.disjoint_left.mpr fun x h1 h2 => (Finset.mem_sdiff.mp h2).2 (Finset.mem_inter.mp h1).2
    have hunionE : E ∩ I ∪ E \ I = E := by
      ext x; simp only [Finset.mem_union, Finset.mem_inter, Finset.mem_sdiff]; tauto
    have hdisjI : Disjoint (E ∩ I) (I \ E) :=
      Finset.disjoint_left.mpr fun x h1 h2 => (Finset.mem_sdiff.mp h2).2 (Finset.mem_inter.mp h1).1
    have hunionI : E ∩ I ∪ I \ E = I := by
      ext x; simp only [Finset.mem_union, Finset.mem_inter, Finset.mem_sdiff]; tauto
    have hsplitE : ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹ =
        ∑ x ∈ E ∩ I, ((x : ℝ) ^ s)⁻¹ + ∑ x ∈ E \ I, ((x : ℝ) ^ s)⁻¹ := by
      rw [← Finset.sum_union hdisjE, hunionE]
    have hsplitI : B_gen s k =
        ∑ x ∈ E ∩ I, ((x : ℝ) ^ s)⁻¹ + ∑ x ∈ I \ E, ((x : ℝ) ^ s)⁻¹ := by
      unfold B_gen
      rw [← Finset.sum_union hdisjI, hunionI]
    linarith
  · intro hEeq
    conv_lhs => rw [hEeq]
    rfl

/-- Helper: stripping the `p`-part of any divisor `m ∣ p^K * N'` (`p` prime, `p ∤ N'`). -/
lemma prime_part_strip {p K N' m : ℕ} (hp : p.Prime) (hN' : 0 < N') (hcop : ¬ (p ∣ N'))
    (hm : m ∣ p ^ K * N') :
    0 < m ∧
    m.factorization p ≤ K ∧
    p ^ (m.factorization p) * (m / p ^ (m.factorization p)) = m ∧
    ¬ (p ∣ m / p ^ (m.factorization p)) ∧
    m / p ^ (m.factorization p) ∣ N' ∧
    0 < m / p ^ (m.factorization p) := by
  have hp_pos : 0 < p := hp.pos
  have hN_pos : 0 < p ^ K * N' := mul_pos (pow_pos hp_pos K) hN'
  have hm_pos : 0 < m := Nat.pos_of_dvd_of_pos hm hN_pos
  have hfac_N : (p ^ K * N').factorization p = K := by
    rw [Nat.factorization_mul (pow_pos hp_pos K).ne' hN'.ne', Finsupp.add_apply,
      Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul, hp.factorization_self, mul_one,
      Nat.factorization_eq_zero_of_not_dvd hcop, add_zero]
  have hfac_le : m.factorization p ≤ K := by
    rw [← hfac_N]
    exact (Nat.factorization_le_iff_dvd hm_pos.ne' hN_pos.ne').mpr hm p
  have hdvd_pow : p ^ (m.factorization p) ∣ m := Nat.ordProj_dvd m p
  have hord : p ^ (m.factorization p) * (m / p ^ (m.factorization p)) = m :=
    Nat.mul_div_cancel' hdvd_pow
  have hnot : ¬ (p ∣ m / p ^ (m.factorization p)) := by
    intro hpm
    have h1 : p ^ (m.factorization p + 1) ∣ m := by
      conv_rhs => rw [← hord]
      rw [pow_succ]
      exact mul_dvd_mul_left (p ^ (m.factorization p)) hpm
    have h2 := (hp.pow_dvd_iff_le_factorization hm_pos.ne').mp h1
    omega
  have hm'_dvd_m : m / p ^ (m.factorization p) ∣ m := ⟨p ^ (m.factorization p), by rw [mul_comm, hord]⟩
  have hm'_dvd : m / p ^ (m.factorization p) ∣ N' :=
    ((hp.coprime_iff_not_dvd.mpr hnot).symm.pow_right K).dvd_of_dvd_mul_left (hm'_dvd_m.trans hm)
  have hm'_pos : 0 < m / p ^ (m.factorization p) := Nat.pos_of_dvd_of_pos hm'_dvd hN'
  exact ⟨hm_pos, hfac_le, hord, hnot, hm'_dvd, hm'_pos⟩

/-- Exact prime-splitting recursion for `smoothDensity`:
if `N = p^K * N'` with `p` prime and `p ∤ N'`, let `M_j = {m / p^(v_p m) | m ∈ M, v_p m ≤ j}`.
Then `smoothDensity s N M = ∑_{h=0}^K p^{-h s} (f h - f (h-1))` where `f j = smoothDensity s N' M_j`. -/
theorem smoothDensity_prime_split
    {s : ℝ} (hs : 0 < s) {p K N' : ℕ} (hp : p.Prime) (hN' : 0 < N') (hcop : ¬ (p ∣ N'))
    (M : Finset ℕ) (hM : ∀ m ∈ M, m ∣ p ^ K * N') :
    let N := p ^ K * N'
    let Mslice : ℕ → Finset ℕ := fun j =>
      (M.filter (fun m => m.factorization p ≤ j)).image (fun m => m / p ^ (m.factorization p))
    let f : ℕ → ℝ := fun j => smoothDensity s N' (Mslice j)
    let Δ : ℕ → ℝ := fun h => if h = 0 then f 0 else f h - f (h - 1)
    (∀ h ≤ K, 0 ≤ Δ h) ∧
    smoothDensity s N M = ∑ h ∈ Finset.range (K + 1), ((p : ℝ) ^ s)⁻¹ ^ h * Δ h := by
  intro N Mslice f Δ
  have hp_pos : 0 < p := hp.pos
  have hN_pos : 0 < N := mul_pos (pow_pos hp_pos K) hN'
  have hMslice_dvd : ∀ j, ∀ m' ∈ Mslice j, 0 < m' ∧ m' ∣ N' := by
    intro j m' hm'
    rcases Finset.mem_image.mp hm' with ⟨m, hm, rfl⟩
    obtain ⟨_, _, _, _, hm'_dvd, hm'_pos⟩ := prime_part_strip hp hN' hcop (hM m (Finset.mem_filter.mp hm).1)
    exact ⟨hm'_pos, hm'_dvd⟩
  have hMslice_mono : ∀ {a b}, a ≤ b → Mslice a ⊆ Mslice b := fun hab =>
    Finset.image_subset_image (Finset.subset_iff.mpr fun m hm =>
      Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hm).1, le_trans (Finset.mem_filter.mp hm).2 hab⟩)
  have hdual_mono : ∀ {a b}, a ≤ b → unionDivisors (dualDivisors N' (Mslice a)) ⊆
      unionDivisors (dualDivisors N' (Mslice b)) := fun hab =>
    Finset.biUnion_subset_biUnion_of_subset_left _ (Finset.image_subset_image (hMslice_mono hab))
  have hD_pos : ∀ j, ∀ d ∈ unionDivisors (dualDivisors N' (Mslice j)), 0 < d ∧ d ∣ N' := by
    intro j d hd
    rcases Finset.mem_biUnion.mp hd with ⟨n, hn, hdn⟩
    rcases Finset.mem_image.mp hn with ⟨m', hm', rfl⟩
    obtain ⟨hm'_pos, hm'_dvd⟩ := hMslice_dvd j m' hm'
    have hn_pos : 0 < N' / m' := Nat.div_pos (Nat.le_of_dvd hN' hm'_dvd) hm'_pos
    have hd_dvd : d ∣ N' := (Nat.dvd_of_mem_divisors hdn).trans (Nat.div_dvd_of_dvd hm'_dvd)
    exact ⟨Nat.pos_of_dvd_of_pos (Nat.dvd_of_mem_divisors hdn) hn_pos, hd_dvd⟩
  have hf_mono : ∀ {a b}, a ≤ b → f a ≤ f b := by
    intro a b hab
    dsimp only [f, smoothDensity, unionPriceGen]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    exact Finset.sum_le_sum_of_subset_of_nonneg (hdual_mono hab) fun d hd _ =>
      le_of_lt (J_gen_pos hs (hD_pos b d hd).1)
  have hΔ_nonneg : ∀ h ≤ K, 0 ≤ Δ h := by
    intro h _
    dsimp only [Δ]
    split_ifs with hh
    · dsimp only [f, smoothDensity, unionPriceGen]
      exact mul_nonneg (by positivity) (Finset.sum_nonneg fun d hd => le_of_lt (J_gen_pos hs (hD_pos 0 d hd).1))
    · linarith [hf_mono (Nat.sub_le h 1)]
  refine ⟨hΔ_nonneg, ?_⟩
  set D_all := unionDivisors (dualDivisors N M)
  set D_slice : ℕ → Finset ℕ := fun r => unionDivisors (dualDivisors N' (Mslice (K - r)))
  set S_pairs : Finset (Σ _r : ℕ, ℕ) := (Finset.range (K + 1)).sigma D_slice
  have hD_all_eq : D_all = S_pairs.image (fun x => p ^ x.1 * x.2) := by
    ext d
    simp only [D_all, S_pairs, D_slice, Finset.mem_image, Finset.mem_sigma, Finset.mem_range,
      unionDivisors, dualDivisors, Finset.mem_biUnion, Nat.mem_divisors]
    constructor
    · rintro ⟨n, ⟨m, hm, rfl⟩, ⟨hd_dvd, _⟩⟩
      obtain ⟨hm_pos, hfac_le, hord, _, hm'_dvd, hm'_pos⟩ := prime_part_strip hp hN' hcop (hM m hm)
      set v := m.factorization p
      set m' := m / p ^ v
      have hNm_eq : N / m = p ^ (K - v) * (N' / m') := by
        have h1 : N = (p ^ v * m') * (p ^ (K - v) * (N' / m')) := by
          have hpK : p ^ v * p ^ (K - v) = p ^ K := by rw [← pow_add, Nat.add_sub_of_le hfac_le]
          calc N = p ^ K * N' := rfl
            _ = (p ^ v * p ^ (K - v)) * (m' * (N' / m')) := by rw [hpK, Nat.mul_div_cancel' hm'_dvd]
            _ = (p ^ v * m') * (p ^ (K - v) * (N' / m')) := by ring
        rw [hord] at h1
        exact Nat.div_eq_of_eq_mul_right hm_pos h1
      rw [hNm_eq] at hd_dvd
      have hN'm'_pos : 0 < N' / m' := Nat.div_pos (Nat.le_of_dvd hN' hm'_dvd) hm'_pos
      have hcop_N' : ¬ (p ∣ N' / m') := fun h => hcop (h.trans (Nat.div_dvd_of_dvd hm'_dvd))
      obtain ⟨_, hr_le, hd_ord, _, he_dvd, _⟩ := prime_part_strip hp hN'm'_pos hcop_N' hd_dvd
      have hr_lt : d.factorization p < K + 1 := by omega
      have hv_le : m.factorization p ≤ K - d.factorization p := by omega
      refine ⟨⟨d.factorization p, d / p ^ (d.factorization p)⟩,
        ⟨hr_lt, ⟨N' / m', ⟨m', Finset.mem_image.mpr
          ⟨m, Finset.mem_filter.mpr ⟨hm, hv_le⟩, rfl⟩, rfl⟩,
          ⟨he_dvd, hN'm'_pos.ne'⟩⟩⟩, hd_ord⟩
    · rintro ⟨⟨r, e⟩, ⟨hrK, ⟨n', ⟨m', hm', rfl⟩, ⟨he_dvd, hn'_ne⟩⟩⟩, rfl⟩
      rcases Finset.mem_image.mp hm' with ⟨m, hm, rfl⟩
      have hmM := (Finset.mem_filter.mp hm).1
      have hvm : m.factorization p ≤ K - r := (Finset.mem_filter.mp hm).2
      obtain ⟨hm_pos, hfac_le, hord, _, hm'_dvd, _⟩ := prime_part_strip hp hN' hcop (hM m hmM)
      set v := m.factorization p
      set m' := m / p ^ v
      have hNm_eq : N / m = p ^ (K - v) * (N' / m') := by
        have h1 : N = (p ^ v * m') * (p ^ (K - v) * (N' / m')) := by
          have hpK : p ^ v * p ^ (K - v) = p ^ K := by rw [← pow_add, Nat.add_sub_of_le hfac_le]
          calc N = p ^ K * N' := rfl
            _ = (p ^ v * p ^ (K - v)) * (m' * (N' / m')) := by rw [hpK, Nat.mul_div_cancel' hm'_dvd]
            _ = (p ^ v * m') * (p ^ (K - v) * (N' / m')) := by ring
        rw [hord] at h1
        exact Nat.div_eq_of_eq_mul_right hm_pos h1
      have hr_le_K : r ≤ K := Nat.lt_succ_iff.mp hrK
      have hr_le_Kv : r ≤ K - v := by
        have h1 : v ≤ K - r := hvm
        omega
      refine ⟨N / m, ⟨m, hmM, rfl⟩, ?_, ?_⟩
      · rw [hNm_eq]; exact mul_dvd_mul (Nat.pow_dvd_pow p hr_le_Kv) he_dvd
      · rw [hNm_eq]; exact mul_ne_zero (pow_pos hp_pos _).ne' hn'_ne
  have hinj : Set.InjOn (fun x : Σ _r : ℕ, ℕ => p ^ x.1 * x.2) (S_pairs : Set (Σ _r : ℕ, ℕ)) := by
    rintro ⟨r₁, e₁⟩ h₁ ⟨r₂, e₂⟩ h₂ heq
    dsimp only at heq
    simp only [S_pairs, D_slice, Finset.mem_coe, Finset.mem_sigma, Finset.mem_range] at h₁ h₂
    obtain ⟨he₁_pos, he₁_dvd⟩ := hD_pos (K - r₁) e₁ h₁.2
    obtain ⟨he₂_pos, he₂_dvd⟩ := hD_pos (K - r₂) e₂ h₂.2
    have hnot₁ : ¬ (p ∣ e₁) := fun h => hcop (h.trans he₁_dvd)
    have hnot₂ : ¬ (p ∣ e₂) := fun h => hcop (h.trans he₂_dvd)
    have hfac₁ : (p ^ r₁ * e₁).factorization p = r₁ := by
      rw [Nat.factorization_mul (pow_pos hp_pos r₁).ne' he₁_pos.ne', Finsupp.add_apply,
        Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul, hp.factorization_self, mul_one,
        Nat.factorization_eq_zero_of_not_dvd hnot₁, add_zero]
    have hfac₂ : (p ^ r₂ * e₂).factorization p = r₂ := by
      rw [Nat.factorization_mul (pow_pos hp_pos r₂).ne' he₂_pos.ne', Finsupp.add_apply,
        Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul, hp.factorization_self, mul_one,
        Nat.factorization_eq_zero_of_not_dvd hnot₂, add_zero]
    have hr : r₁ = r₂ := by rw [← hfac₁, heq, hfac₂]
    subst hr
    have he : e₁ = e₂ := Nat.eq_of_mul_eq_mul_left (pow_pos hp_pos r₁) heq
    subst he; rfl
  set q : ℝ := ((p : ℝ) ^ s)⁻¹
  have hp_rpow_pos : (0 : ℝ) < (p : ℝ) ^ s := Real.rpow_pos_of_pos (Nat.cast_pos.mpr hp_pos) s
  have hN_pow : ((N : ℝ) ^ s)⁻¹ = q ^ K * ((N' : ℝ) ^ s)⁻¹ := by
    dsimp only [N, q]
    rw [Nat.cast_mul, Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _), mul_inv,
      Nat.cast_pow, ← Real.rpow_natCast, ← Real.rpow_mul (Nat.cast_nonneg p),
      mul_comm (K : ℝ) s, Real.rpow_mul (Nat.cast_nonneg p), Real.rpow_natCast, inv_pow]
  have hsum_eval : smoothDensity s N M =
      q ^ K * f K + ∑ r ∈ Finset.Icc 1 K, q ^ (K - r) * (1 - q) * f (K - r) := by
    unfold smoothDensity unionPriceGen
    change ((N : ℝ) ^ s)⁻¹ * ∑ d ∈ D_all, J_gen s d = _
    rw [hD_all_eq, Finset.sum_image hinj, Finset.sum_sigma]
    have hsplit_r : ∑ r ∈ Finset.range (K + 1), ∑ e ∈ D_slice r, J_gen s (p ^ r * e) =
        (∑ e ∈ D_slice 0, J_gen s e) +
        ∑ r ∈ Finset.Icc 1 K, ∑ e ∈ D_slice r, J_gen s (p ^ r * e) := by
      rw [Finset.range_eq_Ico]
      have hIco : Finset.Ico 0 (K + 1) = insert 0 (Finset.Icc 1 K) := by
        ext x; simp only [Finset.mem_Ico, Finset.mem_insert, Finset.mem_Icc]; omega
      rw [hIco, Finset.sum_insert (by simp)]
      simp
    rw [hsplit_r, mul_add, hN_pow]
    congr 1
    · dsimp only [f, smoothDensity, unionPriceGen, D_slice]
      rw [Nat.sub_zero]; ring
    · rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun r hr => ?_
      have hr1 : 1 ≤ r := (Finset.mem_Icc.mp hr).1
      have hrK : r ≤ K := (Finset.mem_Icc.mp hr).2
      have hinner : ∑ e ∈ D_slice r, J_gen s (p ^ r * e) =
          J_gen s (p ^ r) * ∑ e ∈ D_slice r, J_gen s e := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun e he => ?_
        obtain ⟨_, he_dvd⟩ := hD_pos (K - r) e he
        have hnot_e : ¬ (p ∣ e) := fun h => hcop (h.trans he_dvd)
        exact J_gen_mul_coprime ((hp.coprime_iff_not_dvd.mpr hnot_e).pow_left r)
      rw [hinner, J_gen_prime_pow hp hr1]
      have hpow : (p : ℝ) ^ ((r : ℝ) * s) = ((p : ℝ) ^ s) ^ r := by
        rw [mul_comm, Real.rpow_mul (Nat.cast_nonneg p), Real.rpow_natCast]
      rw [hpow]
      have hq_cancel : q ^ K * ((p : ℝ) ^ s) ^ r = q ^ (K - r) := by
        dsimp only [q]
        have hKeq : K = (K - r) + r := (Nat.sub_add_cancel hrK).symm
        conv_lhs => rw [hKeq, pow_add]
        rw [mul_assoc, ← mul_pow, inv_mul_cancel₀ (ne_of_gt hp_rpow_pos), one_pow, mul_one]
      dsimp only [f, smoothDensity, unionPriceGen, D_slice, q]
      calc q ^ K * ((N' : ℝ) ^ s)⁻¹ *
            (((p : ℝ) ^ s) ^ r * (1 - ((p : ℝ) ^ s)⁻¹) * ∑ e ∈ unionDivisors (dualDivisors N' (Mslice (K - r))), J_gen s e)
          = (q ^ K * ((p : ℝ) ^ s) ^ r) * (1 - q) *
            (((N' : ℝ) ^ s)⁻¹ * ∑ e ∈ unionDivisors (dualDivisors N' (Mslice (K - r))), J_gen s e) := by
            dsimp only [q]; ring
        _ = q ^ (K - r) * (1 - q) *
            (((N' : ℝ) ^ s)⁻¹ * ∑ e ∈ unionDivisors (dualDivisors N' (Mslice (K - r))), J_gen s e) := by
            rw [hq_cancel]
  have hreindex : ∑ r ∈ Finset.Icc 1 K, q ^ (K - r) * (1 - q) * f (K - r) =
      ∑ j ∈ Finset.range K, q ^ j * (1 - q) * f j := by
    refine Finset.sum_bij (fun r _ => K - r) ?_ ?_ ?_ ?_
    · intro r hr; simp only [Finset.mem_Icc] at hr; simp only [Finset.mem_range]; omega
    · intro a ha b hb heq; simp only [Finset.mem_Icc] at ha hb; omega
    · intro j hj; simp only [Finset.mem_range] at hj
      exact ⟨K - j, Finset.mem_Icc.mpr ⟨by omega, by omega⟩, by omega⟩
    · intro r _; rfl
  rw [hsum_eval, hreindex]
  have habel : ∀ n : ℕ, q ^ n * f n + ∑ j ∈ Finset.range n, q ^ j * (1 - q) * f j =
      ∑ h ∈ Finset.range (n + 1), q ^ h * Δ h := by
    intro n
    induction n with
    | zero => simp [Δ]
    | succ n ihn =>
      rw [Finset.sum_range_succ, Finset.sum_range_succ]
      have hstep : q ^ (n + 1) * f (n + 1) + (∑ j ∈ Finset.range n, q ^ j * (1 - q) * f j +
          q ^ n * (1 - q) * f n) =
          (q ^ n * f n + ∑ j ∈ Finset.range n, q ^ j * (1 - q) * f j) +
          q ^ (n + 1) * (f (n + 1) - f n) := by ring
      rw [hstep, ihn]
      simp [Δ]
  exact habel K

/-- A finite positive-weighted mixture of injective pullbacks representing the conditioned
divisibility law on `U_N(M) = {x ∣ N | ∃ m ∈ M, m ∣ x}`. -/
structure FinitePullbackMixture (s : ℝ) (N : ℕ) (M : Finset ℕ) where
  ι : Type
  [fintype : Fintype ι]
  W : ι → ℝ
  ψ : ι → ℕ → ℕ
  hW_pos : ∀ t : ι, 0 < W t
  hW_sum : ∑ t : ι, W t = smoothDensity s N M
  hψ_dvd : ∀ t : ι, ∀ x, x ∣ N → (∃ m ∈ M, m ∣ x) → ψ t x = 0 ∨ (0 < ψ t x ∧ ψ t x ∣ N)
  hψ_inj : ∀ t : ι, ∀ x y,
    x ∣ N → (∃ m ∈ M, m ∣ x) →
    y ∣ N → (∃ m ∈ M, m ∣ y) →
    ψ t x ≠ 0 → ψ t x = ψ t y → x = y
  hpoint : ∀ x, x ∣ N → (∃ m ∈ M, m ∣ x) →
    ∑ t : ι, (if ψ t x = 0 then (0 : ℝ) else W t * ((ψ t x : ℝ) ^ s)⁻¹) = ((x : ℝ) ^ s)⁻¹

attribute [instance] FinitePullbackMixture.fintype

/-- Helper: `smoothDensity s N M` is strictly positive whenever `M` contains a divisor of `N`. -/
lemma smoothDensity_pos_of_nonempty {s : ℝ} (hs : 0 < s) {N : ℕ} (hN : 0 < N)
    {M : Finset ℕ} (hM : ∀ m ∈ M, m ∣ N) (hne : M.Nonempty) :
    0 < smoothDensity s N M := by
  unfold smoothDensity unionPriceGen
  apply mul_pos (by positivity)
  rcases hne with ⟨m, hm⟩
  have hmN := hM m hm
  have hm_pos : 0 < m := Nat.pos_of_dvd_of_pos hmN hN
  have hn_pos : 0 < N / m := Nat.div_pos (Nat.le_of_dvd hN hmN) hm_pos
  have hmem : N / m ∈ unionDivisors (dualDivisors N M) :=
    Finset.mem_biUnion.mpr ⟨N / m, Finset.mem_image.mpr ⟨m, hm, rfl⟩,
      Nat.mem_divisors.mpr ⟨dvd_rfl, hn_pos.ne'⟩⟩
  refine Finset.sum_pos' (fun d hd => ?_) ⟨N / m, hmem, J_gen_pos hs hn_pos⟩
  rcases Finset.mem_biUnion.mp hd with ⟨n, hn, hdn⟩
  rcases Finset.mem_image.mp hn with ⟨m', hm', rfl⟩
  have hm'N := hM m' hm'
  have hm'_pos : 0 < m' := Nat.pos_of_dvd_of_pos hm'N hN
  have hn'_pos : 0 < N / m' := Nat.div_pos (Nat.le_of_dvd hN hm'N) hm'_pos
  exact le_of_lt (J_gen_pos hs (Nat.pos_of_dvd_of_pos (Nat.dvd_of_mem_divisors hdn) hn'_pos))

/-- Helper: `smoothDensity s N ∅ = 0`. -/
lemma smoothDensity_empty (s : ℝ) (N : ℕ) : smoothDensity s N ∅ = 0 := by
  simp [smoothDensity, unionPriceGen, unionDivisors, dualDivisors]

/-- Helper: if `N = p^K * N'` (`p` prime, `p ∤ N'`), `M ⊆ divisors N`, and we have a
`FinitePullbackMixture` for each slice `Mslice j` on `N'`, then we can lift them to a
`FinitePullbackMixture` for `M` on `N` whose first-prime shifts are precisely the jumps `h` with
`Δ h > 0`, preserving exact `p`-adic shift `v_p(ψ_{(h,u)}(x)) = v_p(x) - h`. -/
lemma lift_mixture_one_prime
    {s : ℝ} (hs : 0 < s) {p K N' : ℕ} (hp : p.Prime) (hN' : 0 < N') (hcop : ¬ (p ∣ N'))
    (M : Finset ℕ) (hM : ∀ m ∈ M, m ∣ p ^ K * N')
    (ih_mix : ∀ j ≤ K, FinitePullbackMixture s N'
      ((M.filter (fun m => m.factorization p ≤ j)).image (fun m => m / p ^ (m.factorization p)))) :
    let N := p ^ K * N'
    let Mslice : ℕ → Finset ℕ := fun j =>
      (M.filter (fun m => m.factorization p ≤ j)).image (fun m => m / p ^ (m.factorization p))
    let f : ℕ → ℝ := fun j => smoothDensity s N' (Mslice j)
    let Δ : ℕ → ℝ := fun h => if h = 0 then f 0 else f h - f (h - 1)
    ∃ mix : FinitePullbackMixture s N M,
      ∀ h ≤ K, 0 < Δ h → ∃ t : mix.ι, ∀ x, x ∣ N → (∃ m ∈ M, m ∣ x) →
        (x.factorization p < h → mix.ψ t x = 0) ∧
        (h ≤ x.factorization p → mix.ψ t x ≠ 0 → (mix.ψ t x).factorization p = x.factorization p - h) := by
  intro N Mslice f Δ
  have hp_pos : 0 < p := hp.pos
  have hN_pos : 0 < N := mul_pos (pow_pos hp_pos K) hN'
  obtain ⟨hΔ_nonneg, hsplit⟩ := smoothDensity_prime_split hs hp hN' hcop M hM
  set q : ℝ := ((p : ℝ) ^ s)⁻¹
  have hp_rpow_pos : (0 : ℝ) < (p : ℝ) ^ s := Real.rpow_pos_of_pos (Nat.cast_pos.mpr hp_pos) s
  have hq_pos : 0 < q := inv_pos.mpr hp_rpow_pos
  have hMslice_dvd : ∀ j, ∀ m' ∈ Mslice j, m' ∣ N' := by
    intro j m' hm'
    rcases Finset.mem_image.mp hm' with ⟨m, hm, rfl⟩
    exact (prime_part_strip hp hN' hcop (hM m (Finset.mem_filter.mp hm).1)).2.2.2.2.1
  have hf_sum : ∀ j, f j = ∑ h ∈ Finset.range (j + 1), Δ h := by
    intro j
    induction j with
    | zero => simp [Δ]
    | succ j ihj => rw [Finset.sum_range_succ, ← ihj]; simp [Δ]
  let H_pos := (Finset.range (K + 1)).filter (fun h => 0 < Δ h)
  let J_pos := (Finset.range (K + 1)).filter (fun j => 0 < f j)
  have hJ_nonempty : ∀ j : { j : ℕ // j ∈ J_pos },
      Nonempty (ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).ι := by
    intro j
    have hjK : j.1 ≤ K := Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1)
    have hfj : 0 < f j.1 := (Finset.mem_filter.mp j.2).2
    by_contra hempty
    rw [not_nonempty_iff] at hempty
    have h0 := (ih_mix j.1 hjK).hW_sum
    rw [Finset.sum_eq_zero (fun t _ => (hempty.false t).elim)] at h0
    linarith
  let ι_new := { h : ℕ // h ∈ H_pos } ×
    (∀ j : { j : ℕ // j ∈ J_pos }, (ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).ι)
  let W_new : ι_new → ℝ := fun ⟨h, u⟩ =>
    q ^ h.1 * Δ h.1 * ∏ j : { j : ℕ // j ∈ J_pos },
      ((ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).W (u j) / f j.1)
  let ψ_new : ι_new → ℕ → ℕ := fun ⟨h, u⟩ x =>
    let j := x.factorization p
    if j < h.1 then 0
    else if hj : j ∈ J_pos then
      let y := x / p ^ j
      let m := ih_mix j (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp hj).1))
      let z := m.ψ (u ⟨j, hj⟩) y
      if z = 0 then 0 else p ^ (j - h.1) * z
    else 0
  have hW_new_pos : ∀ t : ι_new, 0 < W_new t := by
    rintro ⟨h, u⟩
    dsimp only [W_new]
    have hΔh : 0 < Δ h.1 := (Finset.mem_filter.mp h.2).2
    refine mul_pos (mul_pos (pow_pos hq_pos _) hΔh) (Finset.prod_pos fun j _ => ?_)
    have hfj : 0 < f j.1 := (Finset.mem_filter.mp j.2).2
    exact div_pos ((ih_mix _ _).hW_pos _) hfj
  have hprod_sum_one :
      ∑ u : (∀ j : { j : ℕ // j ∈ J_pos }, (ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).ι),
        ∏ j : { j : ℕ // j ∈ J_pos },
          ((ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).W (u j) / f j.1) = 1 := by
    let gprod : ∀ j : { j : ℕ // j ∈ J_pos },
        (ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).ι → ℝ :=
      fun j v => (ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).W v / f j.1
    rw [(Fintype.prod_sum gprod).symm]
    refine Finset.prod_eq_one fun j _ => ?_
    dsimp only [gprod]
    rw [← Finset.sum_div, (ih_mix _ _).hW_sum]
    exact div_self (ne_of_gt (Finset.mem_filter.mp j.2).2)
  have hW_new_sum : ∑ t : ι_new, W_new t = smoothDensity s N M := by
    dsimp only [ι_new, W_new]
    rw [Fintype.sum_prod_type]
    have hfactor : ∀ h : { h : ℕ // h ∈ H_pos },
        ∑ u : (∀ j : { j : ℕ // j ∈ J_pos }, (ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).ι),
          q ^ h.1 * Δ h.1 * ∏ j : { j : ℕ // j ∈ J_pos },
            ((ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).W (u j) / f j.1) =
        q ^ h.1 * Δ h.1 := by
      intro h
      rw [← Finset.mul_sum, hprod_sum_one, mul_one]
    simp_rw [hfactor]
    rw [Finset.univ_eq_attach, Finset.sum_attach H_pos (fun h => q ^ h * Δ h)]
    rw [hsplit]
    refine Finset.sum_subset (Finset.filter_subset _ _) fun h hh hnot => ?_
    have hleK : h ≤ K := Nat.lt_succ_iff.mp (Finset.mem_range.mp hh)
    have hge0 := hΔ_nonneg h hleK
    simp only [H_pos, Finset.mem_filter, hh, true_and, not_lt] at hnot
    have h0 : Δ h = 0 := le_antisymm hnot hge0
    simp [h0]
  have hx_mem_slice : ∀ x, x ∣ N → (∃ m ∈ M, m ∣ x) →
      let j := x.factorization p
      0 < x ∧ j ≤ K ∧ x / p ^ j ∣ N' ∧ (∃ m' ∈ Mslice j, m' ∣ x / p ^ j) ∧ j ∈ J_pos := by
    intro x hxN ⟨m, hmM, hmx⟩
    obtain ⟨hx_pos, hjK, hord_x, _, hy_dvd, _⟩ := prime_part_strip hp hN' hcop hxN
    obtain ⟨hm_pos, _, hord_m, hnot_m, _, _⟩ := prime_part_strip hp hN' hcop (hM m hmM)
    have hvm_le : m.factorization p ≤ x.factorization p :=
      (Nat.factorization_le_iff_dvd hm_pos.ne' hx_pos.ne').mpr hmx p
    have hm'_mem : m / p ^ (m.factorization p) ∈ Mslice (x.factorization p) :=
      Finset.mem_image.mpr ⟨m, Finset.mem_filter.mpr ⟨hmM, hvm_le⟩, rfl⟩
    have hm'_dvd_m : m / p ^ (m.factorization p) ∣ m := ⟨p ^ (m.factorization p), by rw [mul_comm, hord_m]⟩
    have hm'_dvd_y : m / p ^ (m.factorization p) ∣ x / p ^ (x.factorization p) :=
      ((hp.coprime_iff_not_dvd.mpr hnot_m).symm.pow_right (x.factorization p)).dvd_of_dvd_mul_left
        (by rw [hord_x]; exact hm'_dvd_m.trans hmx)
    have hfj_pos : 0 < f (x.factorization p) :=
      smoothDensity_pos_of_nonempty hs hN' (hMslice_dvd _) ⟨_, hm'_mem⟩
    exact ⟨hx_pos, hjK, hy_dvd, ⟨_, hm'_mem, hm'_dvd_y⟩,
      Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hfj_pos⟩⟩
  let mix : FinitePullbackMixture s N M := {
    ι := ι_new
    W := W_new
    ψ := ψ_new
    hW_pos := hW_new_pos
    hW_sum := hW_new_sum
    hψ_dvd := by
      rintro ⟨h, u⟩ x hxN hxM
      obtain ⟨_, hjK, hy_dvd, hyM, hjJ⟩ := hx_mem_slice x hxN hxM
      dsimp only [ψ_new]
      by_cases hlt : x.factorization p < h.1
      · simp [hlt]
      · simp only [hlt, ↓reduceIte, hjJ, ↓reduceDIte]
        set z := (ih_mix (x.factorization p) hjK).ψ (u ⟨x.factorization p, hjJ⟩) (x / p ^ (x.factorization p))
        by_cases hz : z = 0
        · simp [hz]
        · simp only [hz, ↓reduceIte]
          right
          have hzd := ((ih_mix (x.factorization p) hjK).hψ_dvd (u ⟨x.factorization p, hjJ⟩)
            (x / p ^ (x.factorization p)) hy_dvd hyM).resolve_left hz
          exact ⟨mul_pos (pow_pos hp_pos _) hzd.1, mul_dvd_mul (Nat.pow_dvd_pow p (by omega)) hzd.2⟩
    hψ_inj := by
      rintro ⟨h, u⟩ x₁ x₂ hx₁N hx₁M hx₂N hx₂M hne heq
      obtain ⟨hx₁_pos, hj₁K, hy₁_dvd, hy₁M, hj₁J⟩ := hx_mem_slice x₁ hx₁N hx₁M
      obtain ⟨hx₂_pos, hj₂K, hy₂_dvd, hy₂M, hj₂J⟩ := hx_mem_slice x₂ hx₂N hx₂M
      set j₁ := x₁.factorization p
      set j₂ := x₂.factorization p
      dsimp only [ψ_new] at hne heq
      have hlt₁ : ¬ (j₁ < h.1) := by intro hl; exact hne (by simp [j₁, hl])
      have hlt₂ : ¬ (j₂ < h.1) := by intro hl; exact hne (heq.trans (by simp [j₂, hl]))
      simp only [j₁, j₂] at hlt₁ hlt₂ hj₁J hj₂J
      simp only [hlt₁, hlt₂, ↓reduceIte, hj₁J, hj₂J, ↓reduceDIte] at hne heq
      set z₁ := (ih_mix j₁ hj₁K).ψ (u ⟨j₁, hj₁J⟩) (x₁ / p ^ j₁)
      set z₂ := (ih_mix j₂ hj₂K).ψ (u ⟨j₂, hj₂J⟩) (x₂ / p ^ j₂)
      have hz₁ : z₁ ≠ 0 := by intro h0; exact hne (by simp [z₁, j₁, h0])
      have hz₂ : z₂ ≠ 0 := by intro h0; exact hne (heq.trans (by simp [z₂, j₂, h0]))
      have heq' : p ^ (j₁ - h.1) * z₁ = p ^ (j₂ - h.1) * z₂ := by
        simpa [z₁, z₂, j₁, j₂, hz₁, hz₂] using heq
      have hz₁_props := ((ih_mix j₁ hj₁K).hψ_dvd (u ⟨j₁, hj₁J⟩) _ hy₁_dvd hy₁M).resolve_left hz₁
      have hz₂_props := ((ih_mix j₂ hj₂K).hψ_dvd (u ⟨j₂, hj₂J⟩) _ hy₂_dvd hy₂M).resolve_left hz₂
      have hnot₁ : ¬ (p ∣ z₁) := fun hdz => hcop (hdz.trans hz₁_props.2)
      have hnot₂ : ¬ (p ∣ z₂) := fun hdz => hcop (hdz.trans hz₂_props.2)
      have hfac₁ : (p ^ (j₁ - h.1) * z₁).factorization p = j₁ - h.1 := by
        rw [Nat.factorization_mul (pow_pos hp_pos _).ne' hz₁_props.1.ne', Finsupp.add_apply,
          Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul, hp.factorization_self, mul_one,
          Nat.factorization_eq_zero_of_not_dvd hnot₁, add_zero]
      have hfac₂ : (p ^ (j₂ - h.1) * z₂).factorization p = j₂ - h.1 := by
        rw [Nat.factorization_mul (pow_pos hp_pos _).ne' hz₂_props.1.ne', Finsupp.add_apply,
          Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul, hp.factorization_self, mul_one,
          Nat.factorization_eq_zero_of_not_dvd hnot₂, add_zero]
      have hj_eq : j₁ = j₂ := by
        have : j₁ - h.1 = j₂ - h.1 := by rw [← hfac₁, heq', hfac₂]
        omega
      have hz_eq : z₁ = z₂ := by
        rw [hj_eq] at heq'
        exact Nat.eq_of_mul_eq_mul_left (pow_pos hp_pos _) heq'
      have hy_eq : x₁ / p ^ j₁ = x₂ / p ^ j₂ := by
        have hkey : ∀ (a b : ℕ) (ha : a ∈ J_pos) (hb : b ∈ J_pos) (hab : a = b)
            (y₁ y₂ : ℕ) (hy₁d : y₁ ∣ N') (hy₁m : ∃ m' ∈ Mslice a, m' ∣ y₁)
            (hy₂d : y₂ ∣ N') (hy₂m : ∃ m' ∈ Mslice b, m' ∣ y₂),
            (ih_mix a (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp ha).1))).ψ (u ⟨a, ha⟩) y₁ ≠ 0 →
            (ih_mix a (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp ha).1))).ψ (u ⟨a, ha⟩) y₁ =
            (ih_mix b (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp hb).1))).ψ (u ⟨b, hb⟩) y₂ →
            y₁ = y₂ := by
          intro a b ha hb hab y₁ y₂ hy₁d hy₁m hy₂d hy₂m hne' heq''
          subst hab
          exact (ih_mix a _).hψ_inj (u ⟨a, ha⟩) y₁ y₂ hy₁d hy₁m hy₂d hy₂m hne' heq''
        exact hkey j₁ j₂ hj₁J hj₂J hj_eq _ _ hy₁_dvd hy₁M hy₂_dvd hy₂M hz₁ hz_eq
      have hox₁ := Nat.mul_div_cancel' (Nat.ordProj_dvd x₁ p)
      have hox₂ := Nat.mul_div_cancel' (Nat.ordProj_dvd x₂ p)
      calc x₁ = p ^ j₁ * (x₁ / p ^ j₁) := hox₁.symm
        _ = p ^ j₂ * (x₂ / p ^ j₂) := by rw [hy_eq, hj_eq]
        _ = x₂ := hox₂
    hpoint := by
      intro x hxN hxM
      obtain ⟨hx_pos, hjK, hy_dvd, hyM, hjJ⟩ := hx_mem_slice x hxN hxM
      set j := x.factorization p
      set y := x / p ^ j
      have hfj_pos : 0 < f j := (Finset.mem_filter.mp hjJ).2
      dsimp only [ι_new]
      rw [Fintype.sum_prod_type]
      have hinner : ∀ h : { h : ℕ // h ∈ H_pos },
          ∑ u : (∀ k : { k : ℕ // k ∈ J_pos }, (ih_mix k.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp k.2).1))).ι),
            (if ψ_new ⟨h, u⟩ x = 0 then (0 : ℝ) else W_new ⟨h, u⟩ * ((ψ_new ⟨h, u⟩ x : ℝ) ^ s)⁻¹) =
          if j < h.1 then 0 else q ^ j * Δ h.1 * ((y : ℝ) ^ s)⁻¹ / f j := by
        intro h
        by_cases hlt : j < h.1
        · simp [ψ_new, hlt, j]
        · simp only [hlt, ↓reduceIte]
          have hjge : h.1 ≤ j := not_lt.mp hlt
          let G : ∀ k : { k : ℕ // k ∈ J_pos },
              (ih_mix k.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp k.2).1))).ι → ℝ :=
            fun k v =>
              if k = ⟨j, hjJ⟩ then
                let mk := ih_mix k.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp k.2).1))
                (if mk.ψ v y = 0 then (0 : ℝ) else mk.W v * ((mk.ψ v y : ℝ) ^ s)⁻¹) / f k.1
              else
                (ih_mix k.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp k.2).1))).W v / f k.1
          have hterm : ∀ u : (∀ k : { k : ℕ // k ∈ J_pos }, (ih_mix k.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp k.2).1))).ι),
              (if ψ_new ⟨h, u⟩ x = 0 then (0 : ℝ) else W_new ⟨h, u⟩ * ((ψ_new ⟨h, u⟩ x : ℝ) ^ s)⁻¹) =
              q ^ j * Δ h.1 * ∏ k : { k : ℕ // k ∈ J_pos }, G k (u k) := by
            intro u
            set m := ih_mix j hjK
            set z := m.ψ (u ⟨j, hjJ⟩) y
            have hψ_eval : ψ_new ⟨h, u⟩ x = if z = 0 then 0 else p ^ (j - h.1) * z := by
              dsimp only [ψ_new]
              simp only [j, hlt, ↓reduceIte, hjJ, ↓reduceDIte, y, z, m]
            rw [hψ_eval]
            by_cases hz : z = 0
            · simp only [hz, ↓reduceIte]
              have hzero : ∏ k : { k : ℕ // k ∈ J_pos }, G k (u k) = 0 := by
                refine Finset.prod_eq_zero (Finset.mem_univ ⟨j, hjJ⟩) ?_
                dsimp only [G]
                simp [hz, z, m]
              rw [hzero, mul_zero]
            · have hpz_ne : p ^ (j - h.1) * z ≠ 0 := mul_ne_zero (pow_pos hp_pos _).ne' hz
              simp only [hz, hpz_ne, ↓reduceIte]
              have hprod_split : ∀ g : { k : ℕ // k ∈ J_pos } → ℝ,
                  ∏ k : { k : ℕ // k ∈ J_pos }, g k =
                  g ⟨j, hjJ⟩ * ∏ k ∈ Finset.univ.erase ⟨j, hjJ⟩, g k := fun g =>
                (Finset.mul_prod_erase Finset.univ g (Finset.mem_univ ⟨j, hjJ⟩)).symm
              dsimp only [W_new]
              rw [hprod_split, hprod_split]
              have herase : ∏ k ∈ Finset.univ.erase ⟨j, hjJ⟩, G k (u k) =
                  ∏ k ∈ Finset.univ.erase ⟨j, hjJ⟩,
                    ((ih_mix k.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp k.2).1))).W (u k) / f k.1) := by
                refine Finset.prod_congr rfl fun k hk => ?_
                have hne_k : k ≠ ⟨j, hjJ⟩ := Finset.ne_of_mem_erase hk
                dsimp only [G]; simp [hne_k]
              have hG_at : G ⟨j, hjJ⟩ (u ⟨j, hjJ⟩) = m.W (u ⟨j, hjJ⟩) * ((z : ℝ) ^ s)⁻¹ / f j := by
                dsimp only [G]
                simp only [↓reduceIte, m, z, hz]
              rw [herase, hG_at]
              have hpow_z : (((p ^ (j - h.1) * z : ℕ) : ℝ) ^ s)⁻¹ = q ^ (j - h.1) * ((z : ℝ) ^ s)⁻¹ := by
                dsimp only [q]
                rw [Nat.cast_mul, Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _), mul_inv,
                  Nat.cast_pow, ← Real.rpow_natCast, ← Real.rpow_mul (Nat.cast_nonneg p),
                  mul_comm ((j - h.1 : ℕ) : ℝ) s, Real.rpow_mul (Nat.cast_nonneg p), Real.rpow_natCast, inv_pow]
              rw [hpow_z]
              have hq_add : q ^ h.1 * q ^ (j - h.1) = q ^ j := by
                rw [← pow_add, Nat.add_sub_of_le hjge]
              set rest := ∏ k ∈ Finset.univ.erase ⟨j, hjJ⟩,
                ((ih_mix k.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp k.2).1))).W (u k) / f k.1)
              calc q ^ h.1 * Δ h.1 * (m.W (u ⟨j, hjJ⟩) / f j * rest) * (q ^ (j - h.1) * ((z : ℝ) ^ s)⁻¹)
                  = (q ^ h.1 * q ^ (j - h.1)) * Δ h.1 * (m.W (u ⟨j, hjJ⟩) * ((z : ℝ) ^ s)⁻¹ / f j * rest) := by ring
                _ = q ^ j * Δ h.1 * (m.W (u ⟨j, hjJ⟩) * ((z : ℝ) ^ s)⁻¹ / f j * rest) := by rw [hq_add]
          simp_rw [hterm]
          rw [← Finset.mul_sum, (Fintype.prod_sum G).symm]
          have hprod_eval : ∏ k : { k : ℕ // k ∈ J_pos }, ∑ v, G k v = ((y : ℝ) ^ s)⁻¹ / f j := by
            rw [← Finset.mul_prod_erase Finset.univ _ (Finset.mem_univ ⟨j, hjJ⟩)]
            have hrest : ∏ k ∈ Finset.univ.erase ⟨j, hjJ⟩, ∑ v, G k v = 1 := by
              refine Finset.prod_eq_one fun k hk => ?_
              have hne_k : k ≠ ⟨j, hjJ⟩ := Finset.ne_of_mem_erase hk
              have hG_ne : ∀ v, G k v =
                  (ih_mix k.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp k.2).1))).W v / f k.1 := by
                intro v; dsimp only [G]; simp [hne_k]
              simp_rw [hG_ne]
              rw [← Finset.sum_div, (ih_mix _ _).hW_sum]
              exact div_self (ne_of_gt (Finset.mem_filter.mp k.2).2)
            rw [hrest, mul_one]
            have hG_eq : ∀ v, G ⟨j, hjJ⟩ v =
                (if (ih_mix j hjK).ψ v y = 0 then (0 : ℝ) else (ih_mix j hjK).W v * (((ih_mix j hjK).ψ v y : ℝ) ^ s)⁻¹) / f j := by
              intro v; dsimp only [G]; simp
            simp_rw [hG_eq]
            rw [← Finset.sum_div, (ih_mix j hjK).hpoint y hy_dvd hyM]
          rw [hprod_eval]
          ring
      simp_rw [hinner]
      rw [Finset.univ_eq_attach, Finset.sum_attach H_pos (fun h => if j < h then 0 else q ^ j * Δ h * ((y : ℝ) ^ s)⁻¹ / f j)]
      have hsum_Δ : ∑ h ∈ H_pos, (if j < h then (0 : ℝ) else q ^ j * Δ h * ((y : ℝ) ^ s)⁻¹ / f j) =
          q ^ j * (∑ h ∈ Finset.range (j + 1), Δ h) * ((y : ℝ) ^ s)⁻¹ / f j := by
        have hstep1 : ∑ h ∈ H_pos, (if j < h then (0 : ℝ) else q ^ j * Δ h * ((y : ℝ) ^ s)⁻¹ / f j) =
            ∑ h ∈ Finset.range (K + 1), (if j < h then (0 : ℝ) else q ^ j * Δ h * ((y : ℝ) ^ s)⁻¹ / f j) := by
          refine Finset.sum_subset (Finset.filter_subset _ _) fun h hh hnot => ?_
          have hleK : h ≤ K := Nat.lt_succ_iff.mp (Finset.mem_range.mp hh)
          simp only [H_pos, Finset.mem_filter, hh, true_and, not_lt] at hnot
          have h0 : Δ h = 0 := le_antisymm hnot (hΔ_nonneg h hleK)
          simp [h0]
        rw [hstep1]
        have hstep2 : ∑ h ∈ Finset.range (K + 1), (if j < h then (0 : ℝ) else q ^ j * Δ h * ((y : ℝ) ^ s)⁻¹ / f j) =
            ∑ h ∈ Finset.range (j + 1), (if j < h then (0 : ℝ) else q ^ j * Δ h * ((y : ℝ) ^ s)⁻¹ / f j) := by
          symm
          refine Finset.sum_subset (Finset.range_mono (Nat.succ_le_succ hjK)) fun h hh hnot => ?_
          have hlt : j < h := by simp only [Finset.mem_range] at hh hnot; omega
          simp [hlt]
        rw [hstep2]
        have hstep3 : ∑ h ∈ Finset.range (j + 1), (if j < h then (0 : ℝ) else q ^ j * Δ h * ((y : ℝ) ^ s)⁻¹ / f j) =
            ∑ h ∈ Finset.range (j + 1), (q ^ j * Δ h * ((y : ℝ) ^ s)⁻¹ / f j) := by
          refine Finset.sum_congr rfl fun h hh => ?_
          have hnotlt : ¬ (j < h) := by simp only [Finset.mem_range] at hh; omega
          simp [hnotlt]
        rw [hstep3, ← Finset.sum_div, ← Finset.sum_mul, ← Finset.mul_sum]
      rw [hsum_Δ, ← hf_sum j]
      have hox : p ^ j * y = x := Nat.mul_div_cancel' (Nat.ordProj_dvd x p)
      have hx_pow : ((x : ℝ) ^ s)⁻¹ = q ^ j * ((y : ℝ) ^ s)⁻¹ := by
        conv_lhs => rw [← hox]
        dsimp only [q]
        rw [Nat.cast_mul, Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _), mul_inv,
          Nat.cast_pow, ← Real.rpow_natCast, ← Real.rpow_mul (Nat.cast_nonneg p),
          mul_comm (j : ℝ) s, Real.rpow_mul (Nat.cast_nonneg p), Real.rpow_natCast, inv_pow]
      rw [hx_pow]
      field_simp [ne_of_gt hfj_pos]
  }
  refine ⟨mix, ?_⟩
  intro h hhK hΔh
  have hhH : h ∈ H_pos := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hΔh⟩
  have hu_ex : Nonempty (∀ j : { j : ℕ // j ∈ J_pos },
      (ih_mix j.1 (Nat.lt_succ_iff.mp (Finset.mem_range.mp (Finset.mem_filter.mp j.2).1))).ι) :=
    ⟨fun j => Classical.choice (hJ_nonempty j)⟩
  obtain ⟨u⟩ := hu_ex
  refine ⟨⟨⟨h, hhH⟩, u⟩, ?_⟩
  intro x hxN hxM
  obtain ⟨_, hjK, hy_dvd, hyM, hjJ⟩ := hx_mem_slice x hxN hxM
  constructor
  · intro hlt
    change ψ_new ⟨⟨h, hhH⟩, u⟩ x = 0
    dsimp only [ψ_new]
    simp [hlt]
  · intro hge hne
    change ψ_new ⟨⟨h, hhH⟩, u⟩ x ≠ 0 at hne
    change (ψ_new ⟨⟨h, hhH⟩, u⟩ x).factorization p = x.factorization p - h
    dsimp only [ψ_new] at hne ⊢
    have hnotlt : ¬ (x.factorization p < h) := not_lt.mpr hge
    simp only [hnotlt, ↓reduceIte, hjJ, ↓reduceDIte] at hne ⊢
    set z := (ih_mix (x.factorization p) hjK).ψ (u ⟨x.factorization p, hjJ⟩) (x / p ^ (x.factorization p))
    have hz : z ≠ 0 := by
      intro h0
      have hne' : (if z = 0 then 0 else p ^ (x.factorization p - h) * z) ≠ 0 := hne
      simp [h0] at hne'
    simp only [hz, ↓reduceIte]
    have hz_props := ((ih_mix (x.factorization p) hjK).hψ_dvd (u ⟨x.factorization p, hjJ⟩) _ hy_dvd hyM).resolve_left hz
    have hnot_z : ¬ (p ∣ z) := fun hdz => hcop (hdz.trans hz_props.2)
    rw [Nat.factorization_mul (pow_pos hp_pos _).ne' hz_props.1.ne', Finsupp.add_apply,
      Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul, hp.factorization_self, mul_one,
      Nat.factorization_eq_zero_of_not_dvd hnot_z, add_zero]

/-- **Existence of a `FinitePullbackMixture` for every `N ≥ 1` and `M ⊆ divisors N`**
(by strong induction on `N.primeFactors.card`). -/
theorem exists_finitePullbackMixture {s : ℝ} (hs : 0 < s) :
    ∀ (r : ℕ) (N : ℕ), 0 < N → N.primeFactors.card = r →
    ∀ (M : Finset ℕ), (∀ m ∈ M, m ∣ N) →
      Nonempty (FinitePullbackMixture s N M) := by
  intro r
  induction r with
  | zero =>
    intro N hN hcard M hM
    have hN1 : N = 1 := by
      by_contra hne
      have hp : N.minFac.Prime := Nat.minFac_prime hne
      have hmem : N.minFac ∈ N.primeFactors := Nat.mem_primeFactors.mpr ⟨hp, Nat.minFac_dvd N, hN.ne'⟩
      have hpos : 0 < N.primeFactors.card := Finset.card_pos.mpr ⟨N.minFac, hmem⟩
      omega
    subst hN1
    by_cases hM0 : M = ∅
    · subst hM0
      refine ⟨{
        ι := PEmpty
        W := fun t => t.elim
        ψ := fun t => t.elim
        hW_pos := fun t => t.elim
        hW_sum := by simp [smoothDensity_empty]
        hψ_dvd := fun t => t.elim
        hψ_inj := fun t => t.elim
        hpoint := fun x _ ⟨m, hm, _⟩ => (Finset.notMem_empty m hm).elim
      }⟩
    · have hM1 : M = {1} := by
        ext m; simp only [Finset.mem_singleton]
        constructor
        · intro hm; exact Nat.dvd_one.mp (hM m hm)
        · rintro rfl
          rcases Finset.nonempty_iff_ne_empty.mpr hM0 with ⟨y, hy⟩
          exact (Nat.dvd_one.mp (hM y hy)) ▸ hy
      subst hM1
      refine ⟨{
        ι := Unit
        W := fun _ => 1
        ψ := fun _ x => x
        hW_pos := fun _ => by norm_num
        hW_sum := by simp [smoothDensity, unionPriceGen, unionDivisors, dualDivisors, J_gen_one]
        hψ_dvd := fun _ x hx _ => Or.inr ⟨by have := Nat.dvd_one.mp hx; omega, hx⟩
        hψ_inj := fun _ _ _ _ _ _ _ _ heq => heq
        hpoint := fun x hx _ => by
          have hx1 := Nat.dvd_one.mp hx
          subst hx1; simp
      }⟩
  | succ r ih =>
    intro N hN hcard M hM
    have hN_ne1 : N ≠ 1 := by intro h1; subst h1; simp at hcard
    set p := N.minFac
    have hp : p.Prime := Nat.minFac_prime hN_ne1
    have hp_pos : 0 < p := hp.pos
    have hpdvd : p ∣ N := Nat.minFac_dvd N
    set K := N.factorization p
    have hK_pos : 1 ≤ K := hp.factorization_pos_of_dvd hN.ne' hpdvd
    set N' := N / p ^ K
    have hN_eq : p ^ K * N' = N := Nat.mul_div_cancel' (Nat.ordProj_dvd N p)
    have hN'_pos : 0 < N' := Nat.div_pos (Nat.le_of_dvd hN (Nat.ordProj_dvd N p)) (pow_pos hp_pos K)
    have hcop : ¬ (p ∣ N') := by
      intro hpN'
      have : p ^ (K + 1) ∣ N := by rw [← hN_eq, pow_succ]; exact mul_dvd_mul_left (p ^ K) hpN'
      have := (hp.pow_dvd_iff_le_factorization hN.ne').mp this
      omega
    have hcard' : N'.primeFactors.card = r := by
      have hpf : N.primeFactors = insert p N'.primeFactors := by
        rw [← hN_eq, ((hp.coprime_iff_not_dvd.mpr hcop).pow_left K).primeFactors_mul,
          Nat.primeFactors_pow p (by omega), hp.primeFactors, Finset.singleton_union]
      have hpnot : p ∉ N'.primeFactors := fun h => hcop (Nat.dvd_of_mem_primeFactors h)
      rw [hpf, Finset.card_insert_of_notMem hpnot] at hcard
      omega
    have hM' : ∀ m ∈ M, m ∣ p ^ K * N' := fun m hm => hN_eq.symm ▸ hM m hm
    have hslice_ex : ∀ j ≤ K, FinitePullbackMixture s N'
        ((M.filter (fun m => m.factorization p ≤ j)).image (fun m => m / p ^ (m.factorization p))) := by
      intro j _
      refine Classical.choice (ih N' hN'_pos hcard' _ ?_)
      intro m' hm'
      rcases Finset.mem_image.mp hm' with ⟨m, hm, rfl⟩
      exact (prime_part_strip hp hN'_pos hcop (hM' m (Finset.mem_filter.mp hm).1)).2.2.2.2.1
    obtain ⟨mix, _⟩ := lift_mixture_one_prime hs hp hN'_pos hcop M hM' hslice_ex
    exact ⟨hN_eq ▸ mix⟩

/-- **Theorem 2.6 (Divisibility Concentration Inequality, V9 §1).**
For any `s > 0`, any `N ≥ 1`, any `M ⊆ divisors N`, and any `E ⊆ U_N(M)`:
`∑_{x ∈ E} x⁻ˢ ≤ B_s(|E|) · ρ_s(N, M)`. -/
theorem divisibility_concentration_le
    {s : ℝ} (hs : 0 < s) {N : ℕ} (hN : 0 < N)
    (M E : Finset ℕ) (hM : ∀ m ∈ M, m ∣ N)
    (hE : ∀ x ∈ E, x ∣ N ∧ ∃ m ∈ M, m ∣ x) :
    ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹ ≤ B_gen s E.card * smoothDensity s N M := by
  obtain ⟨mix⟩ := exists_finitePullbackMixture hs N.primeFactors.card N hN rfl M hM
  have hLHS : ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹ =
      ∑ t : mix.ι, mix.W t * ∑ x ∈ E.filter (fun x => mix.ψ t x ≠ 0), ((mix.ψ t x : ℝ) ^ s)⁻¹ := by
    calc ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹
        = ∑ x ∈ E, ∑ t : mix.ι, (if mix.ψ t x = 0 then (0 : ℝ) else mix.W t * ((mix.ψ t x : ℝ) ^ s)⁻¹) :=
          Finset.sum_congr rfl fun x hx => (mix.hpoint x (hE x hx).1 (hE x hx).2).symm
      _ = ∑ t : mix.ι, ∑ x ∈ E, (if mix.ψ t x = 0 then (0 : ℝ) else mix.W t * ((mix.ψ t x : ℝ) ^ s)⁻¹) :=
          Finset.sum_comm
      _ = ∑ t : mix.ι, mix.W t * ∑ x ∈ E.filter (fun x => mix.ψ t x ≠ 0), ((mix.ψ t x : ℝ) ^ s)⁻¹ := by
          refine Finset.sum_congr rfl fun t _ => ?_
          rw [Finset.mul_sum, Finset.sum_filter]
          refine Finset.sum_congr rfl fun x _ => by
            by_cases h0 : mix.ψ t x = 0 <;> simp [h0]
  rw [hLHS, ← mix.hW_sum, Finset.mul_sum]
  refine Finset.sum_le_sum fun t _ => ?_
  rw [mul_comm (B_gen s E.card) (mix.W t)]
  refine mul_le_mul_of_nonneg_left ?_ (le_of_lt (mix.hW_pos t))
  set Et := E.filter (fun x => mix.ψ t x ≠ 0)
  set Tt := Et.image (mix.ψ t)
  have hinj : Set.InjOn (mix.ψ t) (Et : Set ℕ) := by
    intro x hx y hy heq
    have hxE := (Finset.mem_filter.mp hx).1
    have hxn := (Finset.mem_filter.mp hx).2
    have hyE := (Finset.mem_filter.mp hy).1
    exact mix.hψ_inj t x y (hE x hxE).1 (hE x hxE).2 (hE y hyE).1 (hE y hyE).2 hxn heq
  have hsum_img : ∑ y ∈ Tt, ((y : ℝ) ^ s)⁻¹ = ∑ x ∈ Et, ((mix.ψ t x : ℝ) ^ s)⁻¹ :=
    Finset.sum_image (f := fun y : ℕ => ((y : ℝ) ^ s)⁻¹) (fun x hx y hy heq => hinj hx hy heq)
  have hTt_pos : ∀ y ∈ Tt, 0 < y := by
    intro y hy
    rcases Finset.mem_image.mp hy with ⟨x, hx, rfl⟩
    have hxE := (Finset.mem_filter.mp hx).1
    have hxn := (Finset.mem_filter.mp hx).2
    exact ((mix.hψ_dvd t x (hE x hxE).1 (hE x hxE).2).resolve_left hxn).1
  have hcard_le : Tt.card ≤ E.card := by
    calc Tt.card = Et.card := Finset.card_image_of_injOn hinj
      _ ≤ E.card := Finset.card_filter_le _ _
  have hB_mono : B_gen s Tt.card ≤ B_gen s E.card := by
    unfold B_gen
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.Icc_subset_Icc_right hcard_le)
      (fun _ _ _ => by positivity)
  rw [← hsum_img]
  exact (sum_rpow_neg_le_B_gen hs Tt hTt_pos).trans hB_mono

/-- **Theorem 2.7 (Divisibility Concentration Equality Characterization, V9 §1).**
For `s > 0`, `N ≥ 1`, `M ⊆ divisors N`, and nonempty `E ⊆ U_N(M)`:
equality `∑_{x ∈ E} x⁻ˢ = B_s(|E|) · ρ_s(N, M)` holds if and only if there is a single minimal
generator `m₀ ∈ M` dividing every `m ∈ M` and `E = {m₀ · j | 1 ≤ j ≤ |E|}`. -/
theorem divisibility_concentration_eq_iff
    {s : ℝ} (hs : 0 < s) {N : ℕ} (hN : 0 < N)
    (M E : Finset ℕ) (hM : ∀ m ∈ M, m ∣ N)
    (hE : ∀ x ∈ E, x ∣ N ∧ ∃ m ∈ M, m ∣ x) (hE_ne : E.Nonempty) :
    ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹ = B_gen s E.card * smoothDensity s N M ↔
      ∃ m₀ ∈ M, (∀ m ∈ M, m₀ ∣ m) ∧ E = (Finset.Icc 1 E.card).image (fun j => m₀ * j) := by
  constructor
  · intro heq
    have hmin_unique : ∀ m₁ ∈ M, ∀ m₂ ∈ M,
        (∀ m ∈ M, m ∣ m₁ → m = m₁) → (∀ m ∈ M, m ∣ m₂ → m = m₂) → m₁ = m₂ := by
      intro m₁ hm₁ m₂ hm₂ hmin₁ hmin₂
      by_contra hne_m
      have hm₁_pos : 0 < m₁ := Nat.pos_of_dvd_of_pos (hM m₁ hm₁) hN
      have hm₂_pos : 0 < m₂ := Nat.pos_of_dvd_of_pos (hM m₂ hm₂) hN
      have hfac_ne : m₁.factorization ≠ m₂.factorization := fun h =>
        hne_m (Nat.factorization_inj hm₁_pos.ne' hm₂_pos.ne' h)
      obtain ⟨p, hp_ne⟩ : ∃ p, m₁.factorization p ≠ m₂.factorization p := by
        by_contra hall; push Not at hall; exact hfac_ne (Finsupp.ext hall)
      have hp : p.Prime := by
        by_contra hnotp
        have h1 : m₁.factorization p = 0 := Nat.factorization_eq_zero_of_not_prime m₁ hnotp
        have h2 : m₂.factorization p = 0 := Nat.factorization_eq_zero_of_not_prime m₂ hnotp
        exact hp_ne (h1.trans h2.symm)
      have hp_pos : 0 < p := hp.pos
      set K := N.factorization p
      set N' := N / p ^ K
      have hN_eq : p ^ K * N' = N := Nat.mul_div_cancel' (Nat.ordProj_dvd N p)
      have hN'_pos : 0 < N' := Nat.div_pos (Nat.le_of_dvd hN (Nat.ordProj_dvd N p)) (pow_pos hp_pos K)
      have hcop : ¬ (p ∣ N') := by
        intro hpN'
        have : p ^ (K + 1) ∣ N := by rw [← hN_eq, pow_succ]; exact mul_dvd_mul_left (p ^ K) hpN'
        have := (hp.pow_dvd_iff_le_factorization hN.ne').mp this
        omega
      have hM' : ∀ m ∈ M, m ∣ p ^ K * N' := fun m hm => hN_eq.symm ▸ hM m hm
      set Mslice : ℕ → Finset ℕ := fun j =>
        (M.filter (fun m => m.factorization p ≤ j)).image (fun m => m / p ^ (m.factorization p))
      set f : ℕ → ℝ := fun j => smoothDensity s N' (Mslice j)
      set Δ : ℕ → ℝ := fun h => if h = 0 then f 0 else f h - f (h - 1)
      have hMslice_dvd : ∀ j, ∀ m' ∈ Mslice j, m' ∣ N' := by
        intro j m' hm'
        rcases Finset.mem_image.mp hm' with ⟨m, hm, rfl⟩
        exact (prime_part_strip hp hN'_pos hcop (hM' m (Finset.mem_filter.mp hm).1)).2.2.2.2.1
      have hjump_pos : ∀ m₀ ∈ M, (∀ m ∈ M, m ∣ m₀ → m = m₀) →
          m₀.factorization p ≤ K ∧ 0 < Δ (m₀.factorization p) := by
        intro m₀ hm₀ hmin₀
        obtain ⟨hm₀_pos, hvm_le, hord₀, _, hm₀'_dvd, hm₀'_pos⟩ := prime_part_strip hp hN'_pos hcop (hM' m₀ hm₀)
        refine ⟨hvm_le, ?_⟩
        set h := m₀.factorization p
        set m₀' := m₀ / p ^ h
        have hn₀_pos : 0 < N' / m₀' := Nat.div_pos (Nat.le_of_dvd hN'_pos hm₀'_dvd) hm₀'_pos
        have hm₀'_mem : m₀' ∈ Mslice h := Finset.mem_image.mpr ⟨m₀, Finset.mem_filter.mpr ⟨hm₀, le_rfl⟩, rfl⟩
        have hmem_h : N' / m₀' ∈ unionDivisors (dualDivisors N' (Mslice h)) :=
          Finset.mem_biUnion.mpr ⟨N' / m₀', Finset.mem_image.mpr ⟨m₀', hm₀'_mem, rfl⟩,
            Nat.mem_divisors.mpr ⟨dvd_rfl, hn₀_pos.ne'⟩⟩
        dsimp only [Δ]
        split_ifs with hh0
        · exact smoothDensity_pos_of_nonempty hs hN'_pos (hMslice_dvd 0) ⟨m₀', hh0 ▸ hm₀'_mem⟩
        · have hnot_prev : N' / m₀' ∉ unionDivisors (dualDivisors N' (Mslice (h - 1))) := by
            intro hmem_prev
            rcases Finset.mem_biUnion.mp hmem_prev with ⟨n, hn, hdn⟩
            rcases Finset.mem_image.mp hn with ⟨m', hm', rfl⟩
            rcases Finset.mem_image.mp hm' with ⟨m, hm, rfl⟩
            have hmM := (Finset.mem_filter.mp hm).1
            have hvm_lt : m.factorization p ≤ h - 1 := (Finset.mem_filter.mp hm).2
            obtain ⟨_, _, hord, _, hm'_dvd, _⟩ := prime_part_strip hp hN'_pos hcop (hM' m hmM)
            have hdvd_div : N' / m₀' ∣ N' / (m / p ^ (m.factorization p)) := Nat.dvd_of_mem_divisors hdn
            have hm'_dvd_m₀' : m / p ^ (m.factorization p) ∣ m₀' := by
              rcases hdvd_div with ⟨c, hc⟩
              refine ⟨c, ?_⟩
              have h1 : m₀' * (N' / m₀') = N' := Nat.mul_div_cancel' hm₀'_dvd
              have h2 : (m / p ^ (m.factorization p)) * (N' / (m / p ^ (m.factorization p))) = N' :=
                Nat.mul_div_cancel' hm'_dvd
              have h3 : (m / p ^ (m.factorization p)) * c * (N' / m₀') = m₀' * (N' / m₀') := by
                calc (m / p ^ (m.factorization p)) * c * (N' / m₀')
                    = (m / p ^ (m.factorization p)) * (N' / m₀' * c) := by ring
                  _ = (m / p ^ (m.factorization p)) * (N' / (m / p ^ (m.factorization p))) := by rw [← hc]
                  _ = N' := h2
                  _ = m₀' * (N' / m₀') := h1.symm
              exact (Nat.eq_of_mul_eq_mul_right hn₀_pos h3).symm
            have hm_dvd_m₀ : m ∣ m₀ := by
              rw [← hord, ← hord₀]
              exact mul_dvd_mul (Nat.pow_dvd_pow p (by omega)) hm'_dvd_m₀'
            have heqm := hmin₀ m hmM hm_dvd_m₀
            subst heqm
            omega
          have hsub : unionDivisors (dualDivisors N' (Mslice (h - 1))) ⊆
              unionDivisors (dualDivisors N' (Mslice h)) :=
            Finset.biUnion_subset_biUnion_of_subset_left _ (Finset.image_subset_image
              (Finset.image_subset_image (Finset.subset_iff.mpr fun m hm =>
                Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp hm).1, le_trans (Finset.mem_filter.mp hm).2 (Nat.sub_le h 1)⟩)))
          have hlt_sum : ∑ d ∈ unionDivisors (dualDivisors N' (Mslice (h - 1))), J_gen s d <
              ∑ d ∈ unionDivisors (dualDivisors N' (Mslice h)), J_gen s d := by
            have hadd := Finset.sum_sdiff hsub (f := J_gen s)
            have hsdiff_pos : 0 < ∑ d ∈ unionDivisors (dualDivisors N' (Mslice h)) \
                unionDivisors (dualDivisors N' (Mslice (h - 1))), J_gen s d := by
              refine Finset.sum_pos' (fun d hd => ?_)
                ⟨N' / m₀', Finset.mem_sdiff.mpr ⟨hmem_h, hnot_prev⟩, J_gen_pos hs hn₀_pos⟩
              rcases Finset.mem_biUnion.mp (Finset.mem_sdiff.mp hd).1 with ⟨n, hn, hdn⟩
              rcases Finset.mem_image.mp hn with ⟨m', hm', rfl⟩
              have hm'd := hMslice_dvd h m' hm'
              have hn_p : 0 < N' / m' := Nat.div_pos (Nat.le_of_dvd hN'_pos hm'd) (Nat.pos_of_dvd_of_pos hm'd hN'_pos)
              exact le_of_lt (J_gen_pos hs (Nat.pos_of_dvd_of_pos (Nat.dvd_of_mem_divisors hdn) hn_p))
            linarith
          dsimp only [f, smoothDensity, unionPriceGen]
          have hpos_inv : (0 : ℝ) < ((N' : ℝ) ^ s)⁻¹ := by positivity
          nlinarith
      obtain ⟨h₁K, hΔ₁⟩ := hjump_pos m₁ hm₁ hmin₁
      obtain ⟨h₂K, hΔ₂⟩ := hjump_pos m₂ hm₂ hmin₂
      have hslice_ex : ∀ j ≤ K, FinitePullbackMixture s N' (Mslice j) := fun j _ =>
        Classical.choice (exists_finitePullbackMixture hs N'.primeFactors.card N' hN'_pos rfl _ (hMslice_dvd j))
      obtain ⟨mix', hshift⟩ := lift_mixture_one_prime hs hp hN'_pos hcop M hM' hslice_ex
      obtain ⟨t₁, ht₁⟩ := hshift (m₁.factorization p) h₁K hΔ₁
      obtain ⟨t₂, ht₂⟩ := hshift (m₂.factorization p) h₂K hΔ₂
      have hE_eq_all : ∀ t : mix'.ι,
          (∀ x ∈ E, mix'.ψ t x ≠ 0) ∧ E.image (mix'.ψ t) = Finset.Icc 1 E.card := by
        have hLHS : ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹ =
            ∑ t : mix'.ι, mix'.W t * ∑ x ∈ E.filter (fun x => mix'.ψ t x ≠ 0), ((mix'.ψ t x : ℝ) ^ s)⁻¹ := by
          calc ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹
              = ∑ x ∈ E, ∑ t : mix'.ι, (if mix'.ψ t x = 0 then (0 : ℝ) else mix'.W t * ((mix'.ψ t x : ℝ) ^ s)⁻¹) :=
                Finset.sum_congr rfl fun x hx => (mix'.hpoint x (hN_eq.symm ▸ (hE x hx).1) (hE x hx).2).symm
            _ = ∑ t : mix'.ι, ∑ x ∈ E, (if mix'.ψ t x = 0 then (0 : ℝ) else mix'.W t * ((mix'.ψ t x : ℝ) ^ s)⁻¹) :=
                Finset.sum_comm
            _ = ∑ t : mix'.ι, mix'.W t * ∑ x ∈ E.filter (fun x => mix'.ψ t x ≠ 0), ((mix'.ψ t x : ℝ) ^ s)⁻¹ := by
                refine Finset.sum_congr rfl fun t _ => ?_
                rw [Finset.mul_sum, Finset.sum_filter]
                refine Finset.sum_congr rfl fun x _ => by
                  by_cases h0 : mix'.ψ t x = 0 <;> simp [h0]
        have hle_t : ∀ t : mix'.ι,
            mix'.W t * ∑ x ∈ E.filter (fun x => mix'.ψ t x ≠ 0), ((mix'.ψ t x : ℝ) ^ s)⁻¹ ≤
            mix'.W t * B_gen s E.card := by
          intro t
          refine mul_le_mul_of_nonneg_left ?_ (le_of_lt (mix'.hW_pos t))
          set Et := E.filter (fun x => mix'.ψ t x ≠ 0)
          set Tt := Et.image (mix'.ψ t)
          have hinj : Set.InjOn (mix'.ψ t) (Et : Set ℕ) := by
            intro x hx y hy heq'
            have hxE := (Finset.mem_filter.mp hx).1
            have hyE := (Finset.mem_filter.mp hy).1
            exact mix'.hψ_inj t x y (hN_eq.symm ▸ (hE x hxE).1) (hE x hxE).2
              (hN_eq.symm ▸ (hE y hyE).1) (hE y hyE).2 (Finset.mem_filter.mp hx).2 heq'
          have hTt_pos : ∀ y ∈ Tt, 0 < y := by
            intro y hy
            rcases Finset.mem_image.mp hy with ⟨x, hx, rfl⟩
            have hxE := (Finset.mem_filter.mp hx).1
            exact ((mix'.hψ_dvd t x (hN_eq.symm ▸ (hE x hxE).1) (hE x hxE).2).resolve_left
              (Finset.mem_filter.mp hx).2).1
          have hcard_le : Tt.card ≤ E.card :=
            (Finset.card_image_of_injOn hinj).trans_le (Finset.card_filter_le _ _)
          have hB_mono : B_gen s Tt.card ≤ B_gen s E.card :=
            Finset.sum_le_sum_of_subset_of_nonneg (Finset.Icc_subset_Icc_right hcard_le)
              (fun _ _ _ => by positivity)
          have hsum_img : ∑ y ∈ Tt, ((y : ℝ) ^ s)⁻¹ = ∑ x ∈ Et, ((mix'.ψ t x : ℝ) ^ s)⁻¹ :=
            Finset.sum_image (f := fun y : ℕ => ((y : ℝ) ^ s)⁻¹) (fun x hx y hy heq' => hinj hx hy heq')
          rw [← hsum_img]
          exact (sum_rpow_neg_le_B_gen hs Tt hTt_pos).trans hB_mono
        have hsum_eq : ∑ t : mix'.ι, mix'.W t * ∑ x ∈ E.filter (fun x => mix'.ψ t x ≠ 0), ((mix'.ψ t x : ℝ) ^ s)⁻¹ =
            ∑ t : mix'.ι, mix'.W t * B_gen s E.card := by
          rw [← hLHS, heq]
          have hd : smoothDensity s N M = ∑ t : mix'.ι, mix'.W t := by
            rw [← hN_eq]; exact mix'.hW_sum.symm
          rw [hd, Finset.mul_sum]
          refine Finset.sum_congr rfl fun t _ => mul_comm _ _
        intro t
        have ht_eq : mix'.W t * ∑ x ∈ E.filter (fun x => mix'.ψ t x ≠ 0), ((mix'.ψ t x : ℝ) ^ s)⁻¹ =
            mix'.W t * B_gen s E.card := by
          by_contra hne_t
          have hlt_t := lt_of_le_of_ne (hle_t t) hne_t
          have hstrict := Finset.sum_lt_sum (fun u _ => hle_t u) ⟨t, Finset.mem_univ t, hlt_t⟩
          linarith
        have ht_cancel : ∑ x ∈ E.filter (fun x => mix'.ψ t x ≠ 0), ((mix'.ψ t x : ℝ) ^ s)⁻¹ = B_gen s E.card :=
          mul_left_cancel₀ (ne_of_gt (mix'.hW_pos t)) ht_eq
        set Et := E.filter (fun x => mix'.ψ t x ≠ 0)
        set Tt := Et.image (mix'.ψ t)
        have hinj : Set.InjOn (mix'.ψ t) (Et : Set ℕ) := by
          intro x hx y hy heq'
          have hxE := (Finset.mem_filter.mp hx).1
          have hyE := (Finset.mem_filter.mp hy).1
          exact mix'.hψ_inj t x y (hN_eq.symm ▸ (hE x hxE).1) (hE x hxE).2
            (hN_eq.symm ▸ (hE y hyE).1) (hE y hyE).2 (Finset.mem_filter.mp hx).2 heq'
        have hTt_pos : ∀ y ∈ Tt, 0 < y := by
          intro y hy
          rcases Finset.mem_image.mp hy with ⟨x, hx, rfl⟩
          have hxE := (Finset.mem_filter.mp hx).1
          exact ((mix'.hψ_dvd t x (hN_eq.symm ▸ (hE x hxE).1) (hE x hxE).2).resolve_left
            (Finset.mem_filter.mp hx).2).1
        have hsum_img : ∑ y ∈ Tt, ((y : ℝ) ^ s)⁻¹ = B_gen s E.card := by
          rw [Finset.sum_image (f := fun y : ℕ => ((y : ℝ) ^ s)⁻¹) (fun x hx y hy heq' => hinj hx hy heq')]
          exact ht_cancel
        have hcard_le : Tt.card ≤ E.card :=
          (Finset.card_image_of_injOn hinj).trans_le (Finset.card_filter_le _ _)
        have hcard_eq : Tt.card = E.card := by
          by_contra hlt_c
          have hlt : Tt.card < E.card := lt_of_le_of_ne hcard_le hlt_c
          have hB_lt : B_gen s Tt.card < B_gen s E.card := by
            unfold B_gen
            have hsub : Finset.Icc 1 Tt.card ⊆ Finset.Icc 1 E.card := Finset.Icc_subset_Icc_right hcard_le
            have hmemE : E.card ∈ Finset.Icc 1 E.card := Finset.mem_Icc.mpr ⟨Finset.card_pos.mpr hE_ne, le_rfl⟩
            have hnotE : E.card ∉ Finset.Icc 1 Tt.card := by simp only [Finset.mem_Icc]; omega
            have hadd : ∑ j ∈ Finset.Icc 1 E.card \ Finset.Icc 1 Tt.card, ((j : ℝ) ^ s)⁻¹ +
                ∑ j ∈ Finset.Icc 1 Tt.card, ((j : ℝ) ^ s)⁻¹ =
                ∑ j ∈ Finset.Icc 1 E.card, ((j : ℝ) ^ s)⁻¹ :=
              Finset.sum_sdiff hsub
            have hspos : 0 < ∑ j ∈ Finset.Icc 1 E.card \ Finset.Icc 1 Tt.card, ((j : ℝ) ^ s)⁻¹ :=
              Finset.sum_pos' (fun _ _ => by positivity)
                ⟨E.card, Finset.mem_sdiff.mpr ⟨hmemE, hnotE⟩,
                  inv_pos.mpr (Real.rpow_pos_of_pos (Nat.cast_pos.mpr (Finset.card_pos.mpr hE_ne)) s)⟩
            linarith
          have hle_B := sum_rpow_neg_le_B_gen hs Tt hTt_pos
          linarith
        have hEt_eq : Et = E :=
          Finset.eq_of_subset_of_card_le (Finset.filter_subset _ _)
            (by rw [← Finset.card_image_of_injOn hinj]; exact le_of_eq hcard_eq.symm)
        have hall_ne : ∀ x ∈ E, mix'.ψ t x ≠ 0 := by
          intro x hx
          rw [← hEt_eq] at hx
          exact (Finset.mem_filter.mp hx).2
        have hTt_eq : Tt = Finset.Icc 1 E.card := by
          rw [← hcard_eq] at hsum_img ⊢
          exact (sum_rpow_neg_eq_B_gen_iff hs Tt hTt_pos).mp hsum_img
        refine ⟨hall_ne, ?_⟩
        dsimp only [Tt] at hTt_eq
        rwa [hEt_eq] at hTt_eq
      obtain ⟨hne₁, himg₁⟩ := hE_eq_all t₁
      obtain ⟨hne₂, himg₂⟩ := hE_eq_all t₂
      have hmax_le₁ : ∀ x ∈ E, x.factorization p ≥ m₁.factorization p ∧
          (mix'.ψ t₁ x).factorization p = x.factorization p - m₁.factorization p := by
        intro x hx
        have h := ht₁ x (hN_eq.symm ▸ (hE x hx).1) (hE x hx).2
        have hge : m₁.factorization p ≤ x.factorization p := by
          by_contra hlt; exact hne₁ x hx (h.1 (not_le.mp hlt))
        exact ⟨hge, h.2 hge (hne₁ x hx)⟩
      have hmax_le₂ : ∀ x ∈ E, x.factorization p ≥ m₂.factorization p ∧
          (mix'.ψ t₂ x).factorization p = x.factorization p - m₂.factorization p := by
        intro x hx
        have h := ht₂ x (hN_eq.symm ▸ (hE x hx).1) (hE x hx).2
        have hge : m₂.factorization p ≤ x.factorization p := by
          by_contra hlt; exact hne₂ x hx (h.1 (not_le.mp hlt))
        exact ⟨hge, h.2 hge (hne₂ x hx)⟩
      obtain ⟨x_max, hx_max_E, hx_max_ge⟩ := Finset.exists_max_image E (fun x => x.factorization p) hE_ne
      have hy₂_ex : ∃ y₂ ∈ E, mix'.ψ t₂ y₂ = mix'.ψ t₁ x_max := by
        have hmem : mix'.ψ t₁ x_max ∈ E.image (mix'.ψ t₂) := by
          rw [himg₂, ← himg₁]; exact Finset.mem_image_of_mem _ hx_max_E
        exact Finset.mem_image.mp hmem
      have hy₁_ex : ∃ y₁ ∈ E, mix'.ψ t₁ y₁ = mix'.ψ t₂ x_max := by
        have hmem : mix'.ψ t₂ x_max ∈ E.image (mix'.ψ t₁) := by
          rw [himg₁, ← himg₂]; exact Finset.mem_image_of_mem _ hx_max_E
        exact Finset.mem_image.mp hmem
      rcases hy₂_ex with ⟨y₂, hy₂E, hy₂eq⟩
      rcases hy₁_ex with ⟨y₁, hy₁E, hy₁eq⟩
      have h1 := (hmax_le₁ x_max hx_max_E)
      have h2 := (hmax_le₂ x_max hx_max_E)
      have h3 := (hmax_le₂ y₂ hy₂E)
      have h4 := (hmax_le₁ y₁ hy₁E)
      have hle_y₂ := hx_max_ge y₂ hy₂E
      have hle_y₁ := hx_max_ge y₁ hy₁E
      have heq_fac₁ : y₂.factorization p - m₂.factorization p = x_max.factorization p - m₁.factorization p := by
        rw [← h3.2, hy₂eq, h1.2]
      have heq_fac₂ : y₁.factorization p - m₁.factorization p = x_max.factorization p - m₂.factorization p := by
        rw [← h4.2, hy₁eq, h2.2]
      exact hp_ne (by omega)
    have hM_ne : M.Nonempty := by
      rcases hE_ne with ⟨x, hx⟩
      rcases (hE x hx).2 with ⟨m, hm, _⟩
      exact ⟨m, hm⟩
    obtain ⟨m₀, hm₀M, hm₀_le⟩ := Finset.exists_min_image M id hM_ne
    have hm₀_min : ∀ m ∈ M, m ∣ m₀ → m = m₀ := by
      intro m hm hdm
      have hm₀_pos : 0 < m₀ := Nat.pos_of_dvd_of_pos (hM m₀ hm₀M) hN
      exact le_antisymm (Nat.le_of_dvd hm₀_pos hdm) (hm₀_le m hm)
    have hm₀_dvd_all : ∀ m ∈ M, m₀ ∣ m := by
      intro m hm
      set S := M.filter (fun m' => m' ∣ m)
      have hS_ne : S.Nonempty := ⟨m, Finset.mem_filter.mpr ⟨hm, dvd_rfl⟩⟩
      obtain ⟨m₁, hm₁S, hm₁_le⟩ := Finset.exists_min_image S id hS_ne
      have hm₁M := (Finset.mem_filter.mp hm₁S).1
      have hm₁_dvd_m := (Finset.mem_filter.mp hm₁S).2
      have hm₁_min : ∀ m' ∈ M, m' ∣ m₁ → m' = m₁ := by
        intro m' hm' hdm'
        have hm₁_pos : 0 < m₁ := Nat.pos_of_dvd_of_pos (hM m₁ hm₁M) hN
        have hm'S : m' ∈ S := Finset.mem_filter.mpr ⟨hm', hdm'.trans hm₁_dvd_m⟩
        exact le_antisymm (Nat.le_of_dvd hm₁_pos hdm') (hm₁_le m' hm'S)
      have hEq := hmin_unique m₀ hm₀M m₁ hm₁M hm₀_min hm₁_min
      exact hEq ▸ hm₁_dvd_m
    have hm₀_pos : 0 < m₀ := Nat.pos_of_dvd_of_pos (hM m₀ hm₀M) hN
    have hdens : smoothDensity s N M = ((m₀ : ℝ) ^ s)⁻¹ := by
      have hunion_eq : unionDivisors (dualDivisors N M) = (N / m₀).divisors := by
        ext d
        simp only [unionDivisors, dualDivisors, Finset.mem_biUnion, Finset.mem_image, Nat.mem_divisors]
        constructor
        · rintro ⟨n, ⟨m, hm, rfl⟩, ⟨hdn, _⟩⟩
          have hmN := hM m hm
          have hn_dvd : N / m ∣ N / m₀ := by
            rcases hm₀_dvd_all m hm with ⟨c, rfl⟩
            refine ⟨c, ?_⟩
            have h1 : m₀ * c * (N / (m₀ * c)) = N := Nat.mul_div_cancel' hmN
            have h2 : m₀ * (N / m₀) = N := Nat.mul_div_cancel' (hM m₀ hm₀M)
            have h3 : m₀ * (N / (m₀ * c) * c) = m₀ * (N / m₀) := by
              calc m₀ * (N / (m₀ * c) * c) = m₀ * c * (N / (m₀ * c)) := by ring
                _ = N := h1
                _ = m₀ * (N / m₀) := h2.symm
            exact (Nat.eq_of_mul_eq_mul_left hm₀_pos h3).symm
          exact ⟨hdn.trans hn_dvd, (Nat.div_pos (Nat.le_of_dvd hN (hM m₀ hm₀M)) hm₀_pos).ne'⟩
        · intro ⟨hd, hne0⟩
          exact ⟨N / m₀, ⟨m₀, hm₀M, rfl⟩, ⟨hd, hne0⟩⟩
      unfold smoothDensity unionPriceGen
      rw [hunion_eq, sum_divisors_J_gen hs (N / m₀) (Nat.div_pos (Nat.le_of_dvd hN (hM m₀ hm₀M)) hm₀_pos)]
      have hN_cast : (N : ℝ) = (m₀ : ℝ) * ((N / m₀ : ℕ) : ℝ) := by
        exact_mod_cast (Nat.mul_div_cancel' (hM m₀ hm₀M)).symm
      have hm₀_r : (0 : ℝ) < (m₀ : ℝ) ^ s := Real.rpow_pos_of_pos (Nat.cast_pos.mpr hm₀_pos) s
      have hNm₀_r : (0 : ℝ) < ((N / m₀ : ℕ) : ℝ) ^ s :=
        Real.rpow_pos_of_pos (Nat.cast_pos.mpr (Nat.div_pos (Nat.le_of_dvd hN (hM m₀ hm₀M)) hm₀_pos)) s
      rw [hN_cast, Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _), mul_inv]
      field_simp [ne_of_gt hm₀_r, ne_of_gt hNm₀_r]
    set E' := E.image (fun x => x / m₀)
    have hE_dvd : ∀ x ∈ E, m₀ ∣ x := fun x hx => by
      rcases (hE x hx).2 with ⟨m, hm, hmx⟩
      exact (hm₀_dvd_all m hm).trans hmx
    have hinj_div : Set.InjOn (fun x => x / m₀) (E : Set ℕ) := by
      intro x hx y hy hxy
      dsimp only at hxy
      rw [← Nat.mul_div_cancel' (hE_dvd x hx), ← Nat.mul_div_cancel' (hE_dvd y hy), hxy]
    have hE'_card : E'.card = E.card := Finset.card_image_of_injOn hinj_div
    have hE'_pos : ∀ y ∈ E', 0 < y := by
      intro y hy
      rcases Finset.mem_image.mp hy with ⟨x, hx, rfl⟩
      have hx_pos : 0 < x := Nat.pos_of_dvd_of_pos (hE x hx).1 hN
      exact Nat.div_pos (Nat.le_of_dvd hx_pos (hE_dvd x hx)) hm₀_pos
    have hE'_sum : ∑ y ∈ E', ((y : ℝ) ^ s)⁻¹ = B_gen s E'.card := by
      rw [hE'_card]
      have h1 : ∑ x ∈ E, ((x : ℝ) ^ s)⁻¹ = ((m₀ : ℝ) ^ s)⁻¹ * ∑ y ∈ E', ((y : ℝ) ^ s)⁻¹ := by
        rw [Finset.sum_image (f := fun y : ℕ => ((y : ℝ) ^ s)⁻¹) (fun x hx y hy hxy => hinj_div hx hy hxy),
          Finset.mul_sum]
        refine Finset.sum_congr rfl fun x hx => ?_
        have hx_eq : (x : ℝ) = (m₀ : ℝ) * ((x / m₀ : ℕ) : ℝ) := by
          exact_mod_cast (Nat.mul_div_cancel' (hE_dvd x hx)).symm
        rw [hx_eq, Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _), mul_inv]
      rw [hdens, h1] at heq
      have hm₀_r : ((m₀ : ℝ) ^ s)⁻¹ ≠ 0 := ne_of_gt (inv_pos.mpr (Real.rpow_pos_of_pos (Nat.cast_pos.mpr hm₀_pos) s))
      exact mul_left_cancel₀ hm₀_r (by linarith)
    have hE'_eq : E' = Finset.Icc 1 E.card := by
      rw [← hE'_card]
      exact (sum_rpow_neg_eq_B_gen_iff hs E' hE'_pos).mp hE'_sum
    refine ⟨m₀, hm₀M, hm₀_dvd_all, ?_⟩
    ext x
    simp only [Finset.mem_image]
    constructor
    · intro hx
      have hy : x / m₀ ∈ Finset.Icc 1 E.card := hE'_eq ▸ Finset.mem_image_of_mem _ hx
      exact ⟨x / m₀, hy, Nat.mul_div_cancel' (hE_dvd x hx)⟩
    · rintro ⟨j, hj, rfl⟩
      have hj' : j ∈ E' := hE'_eq.symm ▸ hj
      rcases Finset.mem_image.mp hj' with ⟨y, hy, rfl⟩
      rwa [Nat.mul_div_cancel' (hE_dvd y hy)]
  · rintro ⟨m₀, hm₀M, hm₀_dvd_all, hEeq⟩
    have hm₀_pos : 0 < m₀ := Nat.pos_of_dvd_of_pos (hM m₀ hm₀M) hN
    have hdens : smoothDensity s N M = ((m₀ : ℝ) ^ s)⁻¹ := by
      have hunion_eq : unionDivisors (dualDivisors N M) = (N / m₀).divisors := by
        ext d
        simp only [unionDivisors, dualDivisors, Finset.mem_biUnion, Finset.mem_image, Nat.mem_divisors]
        constructor
        · rintro ⟨n, ⟨m, hm, rfl⟩, ⟨hdn, _⟩⟩
          have hmN := hM m hm
          have hn_dvd : N / m ∣ N / m₀ := by
            rcases hm₀_dvd_all m hm with ⟨c, rfl⟩
            refine ⟨c, ?_⟩
            have h1 : m₀ * c * (N / (m₀ * c)) = N := Nat.mul_div_cancel' hmN
            have h2 : m₀ * (N / m₀) = N := Nat.mul_div_cancel' (hM m₀ hm₀M)
            have h3 : m₀ * (N / (m₀ * c) * c) = m₀ * (N / m₀) := by
              calc m₀ * (N / (m₀ * c) * c) = m₀ * c * (N / (m₀ * c)) := by ring
                _ = N := h1
                _ = m₀ * (N / m₀) := h2.symm
            exact (Nat.eq_of_mul_eq_mul_left hm₀_pos h3).symm
          exact ⟨hdn.trans hn_dvd, (Nat.div_pos (Nat.le_of_dvd hN (hM m₀ hm₀M)) hm₀_pos).ne'⟩
        · intro ⟨hd, hne0⟩
          exact ⟨N / m₀, ⟨m₀, hm₀M, rfl⟩, ⟨hd, hne0⟩⟩
      unfold smoothDensity unionPriceGen
      rw [hunion_eq, sum_divisors_J_gen hs (N / m₀) (Nat.div_pos (Nat.le_of_dvd hN (hM m₀ hm₀M)) hm₀_pos)]
      have hN_cast : (N : ℝ) = (m₀ : ℝ) * ((N / m₀ : ℕ) : ℝ) := by
        exact_mod_cast (Nat.mul_div_cancel' (hM m₀ hm₀M)).symm
      have hm₀_r : (0 : ℝ) < (m₀ : ℝ) ^ s := Real.rpow_pos_of_pos (Nat.cast_pos.mpr hm₀_pos) s
      have hNm₀_r : (0 : ℝ) < ((N / m₀ : ℕ) : ℝ) ^ s :=
        Real.rpow_pos_of_pos (Nat.cast_pos.mpr (Nat.div_pos (Nat.le_of_dvd hN (hM m₀ hm₀M)) hm₀_pos)) s
      rw [hN_cast, Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _), mul_inv]
      field_simp [ne_of_gt hm₀_r, ne_of_gt hNm₀_r]
    rw [hdens]
    conv_lhs => rw [hEeq]
    rw [Finset.sum_image (f := fun y : ℕ => ((y : ℝ) ^ s)⁻¹)
      (fun a _ b _ hab => Nat.eq_of_mul_eq_mul_left hm₀_pos hab)]
    unfold B_gen
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Nat.cast_mul, Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _), mul_inv, mul_comm]

/-- **Theorem 2.8 (Sharp Collective Exact-Order-3 Union Bound `∑ n² ≤ B_k · D(A)`, V9 Theorem 1).** -/
theorem sharp_Bk_union_bound (A : Finset ℕ) (hA : ∀ n ∈ A, 0 < n) :
    ∑ n ∈ A, (n : ℝ) ^ 2 ≤ B_harm A.card * unionPrice A := by
  by_cases hA0 : A = ∅
  · subst hA0; simp [B_harm, unionPrice, unionDivisors]
  · set N := A.lcm id
    have hN_pos : 0 < N := Nat.pos_of_ne_zero fun hN0 => by
      rcases Finset.lcm_eq_zero_iff.mp hN0 with ⟨a, ha, ha0⟩
      exact (hA a ha).ne' ha0
    set M := dualDivisors N A
    have hM_dvd : ∀ m ∈ M, m ∣ N := by
      intro m hm
      rcases Finset.mem_image.mp hm with ⟨n, hn, rfl⟩
      exact Nat.div_dvd_of_dvd (Finset.dvd_lcm (f := id) hn)
    have hinj : Set.InjOn (fun n => N / n) (A : Set ℕ) := by
      intro a ha b hb hab
      dsimp only at hab
      have haN : a ∣ N := Finset.dvd_lcm (f := id) ha
      have hbN : b ∣ N := Finset.dvd_lcm (f := id) hb
      have h1 := Nat.mul_div_cancel' haN
      have h2 := Nat.mul_div_cancel' hbN
      rw [hab] at h1
      have hdiv_pos : 0 < N / b := Nat.div_pos (Nat.le_of_dvd hN_pos hbN) (hA b hb)
      exact Nat.eq_of_mul_eq_mul_right hdiv_pos (h1.trans h2.symm)
    have hM_card : M.card = A.card := Finset.card_image_of_injOn hinj
    have hdual_dual : dualDivisors N M = A := by
      ext n
      simp only [dualDivisors, M, Finset.mem_image]
      constructor
      · rintro ⟨m, ⟨a, ha, rfl⟩, rfl⟩
        have haN : a ∣ N := Finset.dvd_lcm (f := id) ha
        rwa [Nat.div_div_self haN hN_pos.ne']
      · intro hn
        have hnN : n ∣ N := Finset.dvd_lcm (f := id) hn
        exact ⟨N / n, ⟨n, hn, rfl⟩, Nat.div_div_self hnN hN_pos.ne'⟩
    have hconc := divisibility_concentration_le (s := 2) (by norm_num) hN_pos M M hM_dvd
      (fun m hm => ⟨hM_dvd m hm, m, hm, dvd_rfl⟩)
    rw [B_gen_two, hM_card] at hconc
    unfold smoothDensity at hconc
    rw [hdual_dual, unionPriceGen_two] at hconc
    have hsum_M : ∑ m ∈ M, ((m : ℝ) ^ (2 : ℝ))⁻¹ = ((N : ℝ) ^ (2 : ℝ))⁻¹ * ∑ n ∈ A, (n : ℝ) ^ 2 := by
      dsimp only [M, dualDivisors]
      rw [Finset.sum_image (f := fun m : ℕ => ((m : ℝ) ^ (2 : ℝ))⁻¹) (fun a ha b hb hab => hinj ha hb hab),
        Finset.mul_sum]
      refine Finset.sum_congr rfl fun n hn => ?_
      have hnN : n ∣ N := Finset.dvd_lcm (f := id) hn
      have hn_pos : (0 : ℝ) < n := Nat.cast_pos.mpr (hA n hn)
      have hN_r : (0 : ℝ) < N := Nat.cast_pos.mpr hN_pos
      rw [Real.rpow_two, Real.rpow_two, Nat.cast_div hnN (ne_of_gt hn_pos)]
      field_simp [ne_of_gt hn_pos, ne_of_gt hN_r]
    rw [hsum_M] at hconc
    have hN2_pos : (0 : ℝ) < (N : ℝ) ^ (2 : ℝ) := Real.rpow_pos_of_pos (Nat.cast_pos.mpr hN_pos) 2
    have hN2_inv : (0 : ℝ) < ((N : ℝ) ^ (2 : ℝ))⁻¹ := inv_pos.mpr hN2_pos
    have hmul : ((N : ℝ) ^ (2 : ℝ))⁻¹ * ∑ n ∈ A, (n : ℝ) ^ 2 ≤
        ((N : ℝ) ^ (2 : ℝ))⁻¹ * (B_harm A.card * unionPrice A) := by linarith
    exact le_of_mul_le_mul_left hmul hN2_inv

/-- **Theorem 2.9 (Unique Primitive Extremizer `M / 1, …, M / k`, V9 Theorem 1).**
For any finite nonempty set `A` of positive integers with `gcd(A) = 1` (represented as
`∀ g, (∀ n ∈ A, g ∣ n) → g = 1`):
`∑_{n ∈ A} n² = B_{|A|} · D(A)` iff `A = {(lcm (Icc 1 |A|)) / j | 1 ≤ j ≤ |A|}`! -/
theorem sharp_Bk_equality_iff_primitive (A : Finset ℕ) (hA : ∀ n ∈ A, 0 < n)
    (hA_ne : A.Nonempty) (hprim : ∀ g : ℕ, (∀ n ∈ A, g ∣ n) → g = 1) :
    ∑ n ∈ A, (n : ℝ) ^ 2 = B_harm A.card * unionPrice A ↔
      A = (Finset.Icc 1 A.card).image (fun j => ((Finset.Icc 1 A.card).lcm id) / j) := by
  generalize hk : A.card = k
  have hk_pos : 0 < k := hk ▸ Finset.card_pos.mpr hA_ne
  set N := A.lcm id
  have hN_pos : 0 < N := Nat.pos_of_ne_zero fun hN0 => by
    rcases Finset.lcm_eq_zero_iff.mp hN0 with ⟨a, ha, ha0⟩
    exact (hA a ha).ne' ha0
  set M := dualDivisors N A
  have hM_dvd : ∀ m ∈ M, m ∣ N := by
    intro m hm
    rcases Finset.mem_image.mp hm with ⟨n, hn, rfl⟩
    exact Nat.div_dvd_of_dvd (Finset.dvd_lcm (f := id) hn)
  have hinj : Set.InjOn (fun n => N / n) (A : Set ℕ) := by
    intro a ha b hb hab
    dsimp only at hab
    have haN : a ∣ N := Finset.dvd_lcm (f := id) ha
    have hbN : b ∣ N := Finset.dvd_lcm (f := id) hb
    have h1 := Nat.mul_div_cancel' haN
    have h2 := Nat.mul_div_cancel' hbN
    rw [hab] at h1
    have hdiv_pos : 0 < N / b := Nat.div_pos (Nat.le_of_dvd hN_pos hbN) (hA b hb)
    exact Nat.eq_of_mul_eq_mul_right hdiv_pos (h1.trans h2.symm)
  have hM_card : M.card = k := (Finset.card_image_of_injOn hinj).trans hk
  have hM_ne : M.Nonempty := hA_ne.image _
  have hdual_dual : dualDivisors N M = A := by
    ext n
    simp only [dualDivisors, M, Finset.mem_image]
    constructor
    · rintro ⟨m, ⟨a, ha, rfl⟩, rfl⟩
      have haN : a ∣ N := Finset.dvd_lcm (f := id) ha
      rwa [Nat.div_div_self haN hN_pos.ne']
    · intro hn
      have hnN : n ∣ N := Finset.dvd_lcm (f := id) hn
      exact ⟨N / n, ⟨n, hn, rfl⟩, Nat.div_div_self hnN hN_pos.ne'⟩
  have hsum_M : ∑ m ∈ M, ((m : ℝ) ^ (2 : ℝ))⁻¹ = ((N : ℝ) ^ (2 : ℝ))⁻¹ * ∑ n ∈ A, (n : ℝ) ^ 2 := by
    dsimp only [M, dualDivisors]
    rw [Finset.sum_image (f := fun m : ℕ => ((m : ℝ) ^ (2 : ℝ))⁻¹) (fun a ha b hb hab => hinj ha hb hab),
      Finset.mul_sum]
    refine Finset.sum_congr rfl fun n hn => ?_
    have hnN : n ∣ N := Finset.dvd_lcm (f := id) hn
    have hn_pos : (0 : ℝ) < n := Nat.cast_pos.mpr (hA n hn)
    have hN_r : (0 : ℝ) < N := Nat.cast_pos.mpr hN_pos
    rw [Real.rpow_two, Real.rpow_two, Nat.cast_div hnN (ne_of_gt hn_pos)]
    field_simp [ne_of_gt hn_pos, ne_of_gt hN_r]
  have heq_iff : ∑ n ∈ A, (n : ℝ) ^ 2 = B_harm k * unionPrice A ↔
      ∑ m ∈ M, ((m : ℝ) ^ (2 : ℝ))⁻¹ = B_gen 2 M.card * smoothDensity 2 N M := by
    rw [B_gen_two, hM_card, hsum_M]
    unfold smoothDensity
    rw [hdual_dual, unionPriceGen_two]
    have hN2_ne : ((N : ℝ) ^ (2 : ℝ))⁻¹ ≠ 0 :=
      ne_of_gt (inv_pos.mpr (Real.rpow_pos_of_pos (Nat.cast_pos.mpr hN_pos) 2))
    constructor
    · intro h; rw [h]; ring
    · intro h; exact mul_left_cancel₀ hN2_ne (by linarith)
  rw [heq_iff, divisibility_concentration_eq_iff (by norm_num) hN_pos M M hM_dvd
    (fun m hm => ⟨hM_dvd m hm, m, hm, dvd_rfl⟩) hM_ne]
  rw [hM_card]
  have hM_prim : ∀ m₀, (∀ m ∈ M, m₀ ∣ m) → m₀ = 1 := by
    intro m₀ hdvd
    have hm₀_pos : 0 < m₀ := by
      rcases hM_ne with ⟨m, hm⟩
      exact Nat.pos_of_dvd_of_pos (hdvd m hm) (Nat.pos_of_dvd_of_pos (hM_dvd m hm) hN_pos)
    have hm₀N : m₀ ∣ N := by
      rcases hM_ne with ⟨m, hm⟩
      exact (hdvd m hm).trans (hM_dvd m hm)
    have hA_dvd : ∀ n ∈ A, n ∣ N / m₀ := by
      intro n hn
      have hm_dvd : m₀ ∣ N / n := hdvd (N / n) (Finset.mem_image_of_mem _ hn)
      rcases hm_dvd with ⟨c, hc⟩
      refine ⟨c, ?_⟩
      have h1 : n * (N / n) = N := Nat.mul_div_cancel' (Finset.dvd_lcm (f := id) hn)
      have h2 : m₀ * (N / m₀) = N := Nat.mul_div_cancel' hm₀N
      have h3 : m₀ * (n * c) = m₀ * (N / m₀) := by
        calc m₀ * (n * c) = n * (m₀ * c) := by ring
          _ = n * (N / n) := by rw [← hc]
          _ = N := h1
          _ = m₀ * (N / m₀) := h2.symm
      exact (Nat.eq_of_mul_eq_mul_left hm₀_pos h3).symm
    have hN_dvd : N ∣ N / m₀ := Finset.lcm_dvd hA_dvd
    have hle : N ≤ N / m₀ := Nat.le_of_dvd (Nat.div_pos (Nat.le_of_dvd hN_pos hm₀N) hm₀_pos) hN_dvd
    have hmul : m₀ * (N / m₀) = N := Nat.mul_div_cancel' hm₀N
    nlinarith
  set L := (Finset.Icc 1 k).lcm id
  have hL_pos : 0 < L := Nat.pos_of_ne_zero fun hL0 => by
    rcases Finset.lcm_eq_zero_iff.mp hL0 with ⟨j, hj, hj0⟩
    have := (Finset.mem_Icc.mp hj).1
    simp only [id] at hj0
    omega
  constructor
  · rintro ⟨m₀, _, hm₀_all, hMeq⟩
    have hm₀1 : m₀ = 1 := hM_prim m₀ hm₀_all
    subst hm₀1
    have hMeq' : M = Finset.Icc 1 k := by simpa using hMeq
    have hL_dvd_N : L ∣ N := Finset.lcm_dvd fun j hj => hM_dvd j (hMeq'.symm ▸ hj)
    have hA_eq_N : A = (Finset.Icc 1 k).image (fun j => N / j) := by
      calc A = dualDivisors N M := hdual_dual.symm
        _ = dualDivisors N (Finset.Icc 1 k) := by rw [hMeq']
        _ = (Finset.Icc 1 k).image (fun j => N / j) := rfl
    have hNL_dvd_A : ∀ n ∈ A, N / L ∣ n := by
      intro n hn
      rw [hA_eq_N] at hn
      rcases Finset.mem_image.mp hn with ⟨j, hj, rfl⟩
      have hjL : j ∣ L := Finset.dvd_lcm (f := id) hj
      have hj_pos : 0 < j := (Finset.mem_Icc.mp hj).1
      rcases hjL with ⟨c, hc⟩
      refine ⟨c, ?_⟩
      have h1 : j * (N / j) = N := Nat.mul_div_cancel' (hM_dvd j (hMeq'.symm ▸ hj))
      have h2 : L * (N / L) = N := Nat.mul_div_cancel' hL_dvd_N
      have h3 : j * (N / L * c) = j * (N / j) := by
        calc j * (N / L * c) = (j * c) * (N / L) := by ring
          _ = L * (N / L) := by rw [← hc]
          _ = N := h2
          _ = j * (N / j) := h1.symm
      exact (Nat.eq_of_mul_eq_mul_left hj_pos h3).symm
    have hNL1 : N / L = 1 := hprim (N / L) hNL_dvd_A
    have hNL : N = L := by
      have h2 : L * (N / L) = N := Nat.mul_div_cancel' hL_dvd_N
      rw [hNL1, mul_one] at h2; exact h2.symm
    rw [hA_eq_N, hNL]
  · intro hAeq
    have hN_eq_L : N = L := by
      apply Nat.dvd_antisymm
      · refine Finset.lcm_dvd fun n hn => ?_
        rw [hAeq] at hn
        rcases Finset.mem_image.mp hn with ⟨j, hj, rfl⟩
        exact Nat.div_dvd_of_dvd (Finset.dvd_lcm (f := id) hj)
      · have hLmem : L ∈ A := by
          rw [hAeq]
          exact Finset.mem_image.mpr ⟨1, Finset.mem_Icc.mpr ⟨le_rfl, hk_pos⟩, by simp⟩
        exact Finset.dvd_lcm (f := id) hLmem
    have hMeq : M = Finset.Icc 1 k := by
      ext j
      simp only [M, dualDivisors, Finset.mem_image]
      constructor
      · rintro ⟨n, hn, rfl⟩
        rw [hAeq] at hn
        rcases Finset.mem_image.mp hn with ⟨i, hi, rfl⟩
        have hiL : i ∣ L := Finset.dvd_lcm (f := id) hi
        rw [hN_eq_L, Nat.div_div_self hiL hL_pos.ne']
        exact hi
      · intro hj
        have hjL : j ∣ L := Finset.dvd_lcm (f := id) hj
        refine ⟨L / j, ?_, ?_⟩
        · rw [hAeq]; exact Finset.mem_image_of_mem _ hj
        · rw [hN_eq_L, Nat.div_div_self hjL hL_pos.ne']
    refine ⟨1, hMeq.symm ▸ Finset.mem_Icc.mpr ⟨le_rfl, hk_pos⟩,
      fun _ _ => one_dvd _, ?_⟩
    simpa using hMeq

/-- **Corollary 2.10 (Exact `k = 3` Sharp Collective Price `1 / B_3 = 36 / 49`).**
For `k = 3`, `B_3 = 1 + 1/4 + 1/9 = 49/36`, its reciprocal is `36/49`, and the unique primitive
extremizer `A = {6, 3, 2}` attains exact equality `D(A) = 36`, `∑_{n ∈ A} n² = 49`, and
`D(A) / ∑_{n ∈ A} n² = 36 / 49`. -/
theorem sharp_B3_exact :
    B_harm 3 = 49 / 36 ∧
    (B_harm 3)⁻¹ = 36 / 49 ∧
    unionPrice ({6, 3, 2} : Finset ℕ) = 36 ∧
    ∑ n ∈ ({6, 3, 2} : Finset ℕ), (n : ℝ) ^ 2 = 49 ∧
    unionPrice ({6, 3, 2} : Finset ℕ) / ∑ n ∈ ({6, 3, 2} : Finset ℕ), (n : ℝ) ^ 2 = 36 / 49 := by
  have hB3 : B_harm 3 = 49 / 36 := by
    unfold B_harm
    have hIcc : Finset.Icc (1 : ℕ) 3 = {1, 2, 3} := by decide
    rw [hIcc]
    norm_num
  have hdiv : unionDivisors ({6, 3, 2} : Finset ℕ) = (6 : ℕ).divisors := by
    ext d
    simp only [unionDivisors, Finset.mem_biUnion, Finset.mem_insert, Finset.mem_singleton,
      Nat.mem_divisors]
    constructor
    · rintro ⟨n, rfl | rfl | rfl, hdvd, _⟩
      · exact ⟨hdvd, by omega⟩
      · exact ⟨dvd_trans hdvd (by omega : 3 ∣ 6), by omega⟩
      · exact ⟨dvd_trans hdvd (by omega : 2 ∣ 6), by omega⟩
    · rintro ⟨hdvd, _⟩
      exact ⟨6, Or.inl rfl, hdvd, by omega⟩
  have hD : unionPrice ({6, 3, 2} : Finset ℕ) = 36 := by
    unfold unionPrice
    rw [hdiv, sum_divisors_J2 (by omega : 0 < 6)]
    norm_num
  have hH : ∑ n ∈ ({6, 3, 2} : Finset ℕ), (n : ℝ) ^ 2 = 49 := by
    norm_num
  refine ⟨hB3, ?_, hD, hH, ?_⟩
  · rw [hB3]; norm_num
  · rw [hD, hH]

end Stage2


end
end PrimeReuseAndUniversalProbes
