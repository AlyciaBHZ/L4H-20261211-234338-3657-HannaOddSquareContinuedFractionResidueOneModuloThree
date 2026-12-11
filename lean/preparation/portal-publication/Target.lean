import Mathlib

def wishpool_target_prop : Prop :=
  let tail := fun (A : PowerSeries ℤ) (depth : ℕ) =>
    Nat.rec (motive := fun _ => ℕ → PowerSeries ℤ)
      (fun _ => A)
      (fun _ previous j =>
        A - PowerSeries.C (((2 * j + 1 : ℕ) : ℤ) ^ 2) * PowerSeries.X *
          PowerSeries.invOfUnit (previous (j + 1)) 1)
      depth
  let definesSeries := fun (A : PowerSeries ℤ) =>
    PowerSeries.constantCoeff A = 1 ∧
      ∀ d n : ℕ, n ≤ d + 1 →
        PowerSeries.coeff n (1 : PowerSeries ℤ) =
          PowerSeries.coeff n (A - PowerSeries.X * PowerSeries.invOfUnit (tail A d 1) 1)
  let indexAt : ℕ → ℕ := fun k =>
    1 + 3 * Finset.sum (Finset.range k) (fun j =>
      if ((k - 1) / 2 ^ j) % 2 = 1 then 3 ^ j else 0)
  (∃! A : PowerSeries ℤ, definesSeries A) ∧
    ∀ A : PowerSeries ℤ, definesSeries A →
      ∀ n : ℕ, 0 < n →
        (PowerSeries.coeff n A % 3 = 1 ↔
          ∃ k : ℕ, 1 ≤ k ∧ n = indexAt k)
