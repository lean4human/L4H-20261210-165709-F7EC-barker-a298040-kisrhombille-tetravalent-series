import Mathlib

abbrev BarkerA298040.Simplex := Fin 6 × ℤ × ℤ

def BarkerA298040.support (s : BarkerA298040.Simplex) : Finset (ℤ × ℤ) :=
  let i := s.2.1
  let j := s.2.2
  match s.1 with
  | 0 => {(i, j)}
  | 1 => {(i, j), (i + 1, j)}
  | 2 => {(i, j), (i, j + 1)}
  | 3 => {(i + 1, j), (i, j + 1)}
  | 4 => {(i, j), (i + 1, j), (i, j + 1)}
  | 5 => {(i + 1, j), (i, j + 1), (i + 1, j + 1)}

def BarkerA298040.graph : SimpleGraph BarkerA298040.Simplex where
  Adj s t := s ≠ t ∧ (BarkerA298040.support s ⊆ BarkerA298040.support t ∨
    BarkerA298040.support t ⊆ BarkerA298040.support s)
  symm := ⟨fun _ _ h => ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h => h.1 rfl⟩

def BarkerA298040.root : BarkerA298040.Simplex := (1, 0, 0)

noncomputable def BarkerA298040.a (n : ℕ) : ℕ :=
  Set.ncard {s : BarkerA298040.Simplex | BarkerA298040.graph.dist BarkerA298040.root s = n}

def wishpool_target_prop : Prop :=
  (1 - (PowerSeries.X : PowerSeries ℤ)^2)^2 *
      (PowerSeries.mk fun n => (BarkerA298040.a n : ℤ)) =
    1 + 4*PowerSeries.X + 18*PowerSeries.X^2 + 16*PowerSeries.X^3 +
      PowerSeries.X^4 - 4*PowerSeries.X^5
