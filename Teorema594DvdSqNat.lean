import Mathlib.Data.Nat.Factorization.Basic

/-!
# Teorema #594 de MILO (`dvd_of_sq_dvd_sq_nat`)
Extracto puro de `FORMAL_N3/AuditoriaSeccion8_10.lean` (líneas 117–118).
-/

namespace CuadradosMagicos3x3.Nivel3.Seccion8_10

/-- Teorema #594 (`dvd_of_sq_dvd_sq_nat`): si `g ^ 2 ∣ m ^ 2` en `ℕ`, entonces `g ∣ m`. -/
theorem dvd_of_sq_dvd_sq_nat (g m : ℕ) (h : g ^ 2 ∣ m ^ 2) : g ∣ m :=
  (Nat.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp h

end CuadradosMagicos3x3.Nivel3.Seccion8_10
