import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n m : ℕ, Even n → n + 6 ≤ 2 * m →
    let X := Fin n → ZMod 2
    let Y := Fin m → ZMod 2
    let dot (d : ℕ) (u v : Fin d → ZMod 2) : ZMod 2 :=
      Finset.univ.sum (fun i : Fin d => u i * v i)
    let walsh (F : X → Y) (b : Y) (a : X) : ℤ :=
      Finset.univ.sum (fun x : X =>
        if dot m b (F x) + dot n x a = 0 then (1 : ℤ) else -1)
    ¬ ∃ F : X → Y,
      (∃ (c : Y) (l : Fin n → Y) (q : Fin n → Fin n → Y),
        ∀ x : X, F x =
          c + Finset.univ.sum (fun i : Fin n => x i • l i) +
            Finset.univ.sum (fun i : Fin n =>
              Finset.univ.sum (fun j : Fin n =>
                if i < j then (x i * x j) • q i j else 0))) ∧
      Nat.card { b : Y // b ≠ 0 ∧ ∃ a : X, (walsh F b a).natAbs ≠ 2 ^ (n / 2) } =
        2 ^ (m - n / 2) + 2 ^ (m - n / 2 - 2) + 2 ^ (m - n / 2 - 3) - 1
