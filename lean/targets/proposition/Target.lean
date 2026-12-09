import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.LinearAlgebra.Matrix.Hadamard
import Mathlib.Algebra.Order.Chebyshev

open Matrix Finset

/-- The orthogonal projection onto the real adjacency eigenspace with eigenvalue θ. -/
noncomputable def godsilAdjacencySpectralIdempotent {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (θ : ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  let hA : (G.adjMatrix ℝ).IsHermitian := isHermitian_iff_isSymm.mpr G.isSymm_adjMatrix
  ∑ i with hA.eigenvalues i = θ, vecMulVec ⇑(hA.eigenvectorBasis i) ⇑(hA.eigenvectorBasis i)

/-- The sum of the Schur squares of the projections for distinct adjacency eigenvalues. -/
noncomputable def godsilAdjacencyAverageMixing {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    Matrix (Fin n) (Fin n) ℝ :=
  let hA : (G.adjMatrix ℝ).IsHermitian := isHermitian_iff_isSymm.mpr G.isSymm_adjMatrix
  ∑ θ ∈ univ.image hA.eigenvalues, godsilAdjacencySpectralIdempotent G θ ⊙ godsilAdjacencySpectralIdempotent G θ

/-- Conjecture 9.1 of Godsil, Guo and Sobchuk over connected finite simple graphs. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj], G.Connected →
    (godsilAdjacencyAverageMixing G).trace ≤ (godsilAdjacencyAverageMixing (⊤ : SimpleGraph (Fin n))).trace
