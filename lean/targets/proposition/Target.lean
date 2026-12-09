import Mathlib

open Matrix

-- Partial transpose on the second tensor factor (note, before Theorem 1):
-- `(|i,j⟩⟨k,ℓ|)^{Γ_{B'}} = |i,ℓ⟩⟨k,j|`.
def sf_ptB {α β : Type} (M : Matrix (α × β) (α × β) ℂ) : Matrix (α × β) (α × β) ℂ :=
  fun x y => M (x.1, y.2) (y.1, x.2)

-- Rank-one projector `|v⟩⟨v|`.
def sf_proj {ι : Type} (v : ι → ℂ) : Matrix ι ι ℂ := fun x y => v x * star (v y)

-- Orthonormality of a family of vectors in `ℂ^ι` (standard inner product `⟨a|b⟩`).
def sf_Orthonormal {κ ι : Type} [DecidableEq κ] [Fintype ι] (v : κ → ι → ℂ) : Prop :=
  ∀ a b, star (v a) ⬝ᵥ v b = if a = b then 1 else 0

-- Computational basis vector `|x⟩`.
def sf_ket {ι : Type} [DecidableEq ι] (x : ι) : ι → ℂ := fun y => if y = x then 1 else 0

-- Translation matrices `Q^k_{ij} = 1_{j = i + k}` (Eq. (data)).
def sf_Q (G : Type) [AddCommGroup G] [DecidableEq G] (k : G) : Matrix G G ℝ :=
  fun i j => if j = i + k then 1 else 0

-- `|q̄_m⟩ = |m,m⟩` (Eq. (shield)).
def sf_qbar (G : Type) [DecidableEq G] (m : G) : G × G → ℂ := sf_ket (m, m)

-- `|q_{ij}⟩ = ∑_k Q^k_{ij} |k,k⟩` (proof of Theorem 1).
def sf_qvec (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] (i j : G) : G × G → ℂ :=
  ∑ k, ((sf_Q G k i j : ℝ) : ℂ) • sf_ket (k, k)

-- `μ_{ij} = j - i` (Eq. (data)).
def sf_mu {G : Type} [AddCommGroup G] (i j : G) : G := j - i

-- `S_{ij} = 1` (Eq. (data)).
def sf_S {G : Type} (_i _j : G) : ℝ := 1

-- `N_m` = size of the fiber `{(i,j) : μ_{ij} = m}` (proof of Theorem 1).
def sf_N (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] (m : G) : ℕ :=
  (Finset.univ.filter (fun x : G × G => sf_mu x.1 x.2 = m)).card

-- `|t_m⟩ = d^{-1/2} ∑_i |i, i+m⟩` (Eq. (shield)), `d = |G|`.
noncomputable def sf_t (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] (m : G) :
    G × G → ℂ :=
  ((Real.sqrt (Fintype.card G) : ℂ))⁻¹ • ∑ i, sf_ket (i, i + m)

-- `|s_m⟩ = d^{-1/2} ∑_i |i, m-i⟩` (Eq. (shield)), `d = |G|`.
noncomputable def sf_s (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] (m : G) :
    G × G → ℂ :=
  ((Real.sqrt (Fintype.card G) : ℂ))⁻¹ • ∑ i, sf_ket (i, m - i)

-- Theorem 1: the cyclic data over `ℤ_d` satisfy the defining conditions:
-- orthogonal `Q^k`, orthonormal `q̄_m`, factorization `q_{ij} = S_{ij} q̄_{μ_{ij}}`,
-- `N_m = d`, multiplicity `S_{ij}^2 = d / N_{μ_{ij}}`, orthonormal `t_m` and `s_m`,
-- and the shield partial-transpose identity `(∑ |s_m⟩⟨s_m|)^{Γ_{B'}} = ∑ |t_m⟩⟨t_m|`.
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [NeZero d], 2 ≤ d →
    (∀ k : ZMod d, (sf_Q (ZMod d) k)ᵀ * sf_Q (ZMod d) k = 1) ∧
    sf_Orthonormal (sf_qbar (ZMod d)) ∧
    (∀ i j : ZMod d,
      sf_qvec (ZMod d) i j = ((sf_S i j : ℝ) : ℂ) • sf_qbar (ZMod d) (sf_mu i j)) ∧
    (∀ m : ZMod d, sf_N (ZMod d) m = d) ∧
    (∀ i j : ZMod d, sf_S i j ^ 2 = (d : ℝ) / (sf_N (ZMod d) (sf_mu i j) : ℝ)) ∧
    sf_Orthonormal (sf_t (ZMod d)) ∧
    sf_Orthonormal (sf_s (ZMod d)) ∧
    sf_ptB (∑ m, sf_proj (sf_s (ZMod d) m)) = ∑ m, sf_proj (sf_t (ZMod d) m)
