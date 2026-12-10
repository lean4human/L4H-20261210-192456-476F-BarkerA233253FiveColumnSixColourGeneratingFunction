import Mathlib

-- OEIS A233253 (NAME, OFFSET and Barker's empirical generating function in FORMULA).
private abbrev A233253Row := Fin 5 → Fin 6

private def a233253Prior {n : ℕ} (f : Fin n → A233253Row)
    (i : Fin n) (j : Fin 5) (d : Fin 6) : Prop :=
  ∃ r c, (r < i ∨ r = i ∧ c < j) ∧ f r c = d

private instance a233253DecidablePrior {n : ℕ} (f : Fin n → A233253Row)
    (i : Fin n) (j : Fin 5) (d : Fin 6) : Decidable (a233253Prior f i j d) :=
  inferInstanceAs (Decidable (∃ _ _, _ ∧ _))

-- The two flags record whether 1 and 2 were seen before scanning these rows.
private def a233253Normal {n : ℕ} (s : Bool × Bool) (f : Fin n → A233253Row) : Prop :=
  ∀ i j, ((f i j = 2 ∨ f i j = 3 ∨ f i j = 4) → s.1 = true ∨ a233253Prior f i j 1) ∧
    (f i j = 3 → s.2 = true ∨ a233253Prior f i j 2)

private instance a233253DecidableNormal {n : ℕ} (s : Bool × Bool)
    (f : Fin n → A233253Row) : Decidable (a233253Normal s f) :=
  inferInstanceAs (Decidable (∀ _ _, (_ → _) ∧ (_ → _)))

private def a233253RowLegal (c : A233253Row) : Prop :=
  ∀ j : Fin 4, c j.castSucc ≠ c j.succ ∧ (c j.castSucc).val + (c j.succ).val ≠ 5

private instance a233253DecidableRowLegal (c : A233253Row) :
    Decidable (a233253RowLegal c) :=
  inferInstanceAs (Decidable (∀ _, _ ∧ _))

private def a233253AntidiagonalLegal (c d : A233253Row) : Prop :=
  ∀ j : Fin 4, c j.succ ≠ d j.castSucc ∧ (c j.succ).val + (d j.castSucc).val ≠ 5

private instance a233253DecidableAntidiagonalLegal (c d : A233253Row) :
    Decidable (a233253AntidiagonalLegal c d) :=
  inferInstanceAs (Decidable (∀ _, _ ∧ _))

private def a233253Legal {n : ℕ} (A : Fin n × Fin 5 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
    (∀ i, a233253RowLegal (fun j => A (i, j))) ∧
    (∀ (i : Fin n) (h : i.val + 1 < n), a233253AntidiagonalLegal (fun j => A (i, j))
      (fun j => A (⟨i.val + 1, h⟩, j))) ∧
    a233253Normal (false, false) (fun i j => A (i, j))

private instance a233253DecidableLegal {n : ℕ} (A : Fin n × Fin 5 → Fin 6) :
    Decidable (a233253Legal A) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

-- Count each admissible array once. The top-left requirement gives zero at height zero.
def a233253Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin n × Fin 5 → Fin 6 => a233253Legal A)).card

open PowerSeries in
def wishpool_target_prop : Prop :=
  (1 - 32 * X) * (1 - 480 * X + 18432 * X ^ 2) *
    (PowerSeries.mk fun n => (a233253Count n : ℤ)) = 4 * X * (9 - 1120 * X + 30720 * X ^ 2)
