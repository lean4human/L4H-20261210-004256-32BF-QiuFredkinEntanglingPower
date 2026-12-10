import Mathlib

open Matrix
open scoped BigOperators Kronecker ComplexOrder CStarAlgebra Matrix MatrixOrder

/-- A qubit with a local auxiliary system of dimension d. -/
abbrev QiuFredkin.Party (d : ℕ) := Fin 2 × Fin d

def QiuFredkin.swapGate : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  (Equiv.prodComm (Fin 2) (Fin 2)).toPEquiv.toMatrix

/-- The four-qubit Fredkin gate swaps C and D precisely when A and B are both one. -/
def QiuFredkin.fredkin4 :
    Matrix ((Fin 2 × Fin 2) × (Fin 2 × Fin 2)) ((Fin 2 × Fin 2) × (Fin 2 × Fin 2)) ℂ :=
  (single (0, 0) (0, 0) 1 + single (0, 1) (0, 1) 1 + single (1, 0) (1, 0) 1) ⊗ₖ 1 +
    single (1, 1) (1, 1) 1 ⊗ₖ QiuFredkin.swapGate

/-- Output amplitudes in the order A R_A D R_D : B R_B C R_C. -/
def QiuFredkin.output {dA dB dC dD : ℕ}
    (ψA : QiuFredkin.Party dA → ℂ) (ψB : QiuFredkin.Party dB → ℂ)
    (ψC : QiuFredkin.Party dC → ℂ) (ψD : QiuFredkin.Party dD → ℂ)
    (z : (QiuFredkin.Party dA × QiuFredkin.Party dD) ×
      (QiuFredkin.Party dB × QiuFredkin.Party dC)) : ℂ :=
  ∑ q : (Fin 2 × Fin 2) × (Fin 2 × Fin 2),
    QiuFredkin.fredkin4 ((z.1.1.1, z.2.1.1), (z.2.2.1, z.1.2.1)) q *
      (ψA (q.1.1, z.1.1.2) * ψB (q.1.2, z.2.1.2) *
        ψC (q.2.1, z.2.2.2) * ψD (q.2.2, z.1.2.2))

def QiuFredkin.DensityState (n : Type*) [Fintype n] [DecidableEq n] :=
  {rho : CStarMatrix n n ℂ // 0 ≤ rho ∧ Matrix.trace rho = 1}

/-- Trace out the right factor, retaining the left factor. -/
noncomputable def QiuFredkin.partialTraceRight {A B : Type*} [Fintype B]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun a c => ∑ b, joint (a, b) (c, b)

/-- Von Neumann entropy with natural logarithms. -/
noncomputable def QiuFredkin.vonNeumannEntropy
    {n : Type*} [Fintype n] [DecidableEq n] (rho : CStarMatrix n n ℂ) : ℝ :=
  -(Matrix.trace (rho * CFC.log rho)).re

/-- Entropy values in ebits from all normalized local inputs and finite auxiliary dimensions. -/
def QiuFredkin.generatedEntanglement : Set ℝ :=
  {E | ∃ (dA dB dC dD : ℕ)
      (ψA : QiuFredkin.Party dA → ℂ) (ψB : QiuFredkin.Party dB → ℂ)
      (ψC : QiuFredkin.Party dC → ℂ) (ψD : QiuFredkin.Party dD → ℂ)
      (ρ : QiuFredkin.DensityState ((QiuFredkin.Party dA × QiuFredkin.Party dD) ×
        (QiuFredkin.Party dB × QiuFredkin.Party dC))),
      star ψA ⬝ᵥ ψA = 1 ∧ star ψB ⬝ᵥ ψB = 1 ∧
      star ψC ⬝ᵥ ψC = 1 ∧ star ψD ⬝ᵥ ψD = 1 ∧
      (∀ i j, ρ.1 i j = QiuFredkin.output ψA ψB ψC ψD i *
        star (QiuFredkin.output ψA ψB ψC ψD j)) ∧
      E = QiuFredkin.vonNeumannEntropy
        (CStarMatrix.ofMatrix (QiuFredkin.partialTraceRight ρ.1)) / Real.log 2}

noncomputable def QiuFredkin.entanglementGeneration : ℝ :=
  sSup QiuFredkin.generatedEntanglement

def wishpool_target_prop : Prop :=
  QiuFredkin.entanglementGeneration = 2
