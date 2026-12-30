import Teorema594DvdSqNat

namespace Teorema594DvdSqNatVerificado

open CuadradosMagicos3x3.Nivel3.Seccion8_10

/-- Teorema #594 (`dvd_of_sq_dvd_sq_nat`): `g ^ 2 ∣ m ^ 2 → g ∣ m` en `ℕ`. -/
theorem teorema_594_dvd_of_sq_dvd_sq_nat (g m : ℕ) (h : g ^ 2 ∣ m ^ 2) : g ∣ m :=
  dvd_of_sq_dvd_sq_nat g m h

/-- Motor 1: generalización a cualquier exponente no nulo `k ≠ 0` (`g ^ k ∣ m ^ k → g ∣ m`). -/
theorem motor1_generalizacion_potencia_k (k g m : ℕ) (hk : k ≠ 0) (h : g ^ k ∣ m ^ k) : g ∣ m :=
  (Nat.pow_dvd_pow_iff hk).mp h

/-- Motor 2: equivalencia bicondicional exacta `g ^ 2 ∣ m ^ 2 ↔ g ∣ m` en `ℕ`. -/
theorem motor2_equivalencia_bicondicional (g m : ℕ) : g ^ 2 ∣ m ^ 2 ↔ g ∣ m :=
  Nat.pow_dvd_pow_iff (by decide : 2 ≠ 0)

/-- Motor 3: levantamiento a enteros con signo `ℤ`: `g ^ 2 ∣ m ^ 2 → g ∣ m`. -/
theorem motor3_version_entera_Z (g m : ℤ) (h : g ^ 2 ∣ m ^ 2) : g ∣ m := by
  have hnat : g.natAbs ^ 2 ∣ m.natAbs ^ 2 := by
    have h1 : ((g.natAbs ^ 2 : ℕ) : ℤ) ∣ ((m.natAbs ^ 2 : ℕ) : ℤ) := by
      simpa [Int.natAbs_sq] using h
    exact Int.ofNat_dvd.mp h1
  exact Int.natAbs_dvd_natAbs.mp (teorema_594_dvd_of_sq_dvd_sq_nat g.natAbs m.natAbs hnat)

/-- Motor 4: necesidad de `k ≠ 0` (`3 ^ 0 ∣ 2 ^ 0 ∧ ¬ 3 ∣ 2`) y testigos exactos en `c = 2`. -/
theorem motor4_necesidad_k_no_nulo_y_testigos :
    (3 ^ 0 ∣ 2 ^ 0 ∧ ¬ 3 ∣ 2) ∧ (6 ^ 2 ∣ 12 ^ 2 ∧ 6 ∣ 12) ∧ (17 ^ 2 ∣ 51 ^ 2 ∧ 17 ∣ 51) := by
  decide

/-- Teorema Maestro #594. -/
theorem teorema_maestro_594 :
    (∀ g m : ℕ, g ^ 2 ∣ m ^ 2 → g ∣ m) ∧
    (∀ g m : ℕ, g ^ 2 ∣ m ^ 2 ↔ g ∣ m) ∧
    (∀ g m : ℤ, g ^ 2 ∣ m ^ 2 → g ∣ m) ∧
    (3 ^ 0 ∣ 2 ^ 0 ∧ ¬ 3 ∣ 2) :=
  ⟨teorema_594_dvd_of_sq_dvd_sq_nat, motor2_equivalencia_bicondicional,
   motor3_version_entera_Z, motor4_necesidad_k_no_nulo_y_testigos.1⟩

#print axioms teorema_594_dvd_of_sq_dvd_sq_nat
#print axioms motor1_generalizacion_potencia_k
#print axioms motor2_equivalencia_bicondicional
#print axioms motor3_version_entera_Z
#print axioms motor4_necesidad_k_no_nulo_y_testigos
#print axioms teorema_maestro_594

end Teorema594DvdSqNatVerificado
