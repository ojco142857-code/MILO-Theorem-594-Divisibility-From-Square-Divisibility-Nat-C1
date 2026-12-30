# Teorema #594 de MILO (`dvd_of_sq_dvd_sq_nat`) / MILO Theorem #594 (`dvd_of_sq_dvd_sq_nat`)

**Autor / Author:** Guillermo Antonio Rojas Avilés (MILO, Honda, Tolima, Colombia — https://cuadradosmagicos3x3.com/)  
**Fuente original / Source:** `FORMAL_N3/AuditoriaSeccion8_10.lean` (líneas 117–118)  
**Verificación / Verification:** Lean 4.36.0 + Mathlib (`EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, sin `native_decide`) y SymPy.

---

## Español

### Enunciado del Teorema #594
En la Sección 8.10 del Nivel 3 ($N_3$), para extraer divisores comunes en identidades cuadráticas de $c = 2$ (como $g_z^2 \mid K_A^2 \implies g_z \mid K_A$, Teorema #593), el **Teorema #594 de MILO (`dvd_of_sq_dvd_sq_nat`)** certifica la ley de cancelación de cuadrados en $\mathbb{N}$:
$$\forall g, m \in \mathbb{N},\quad g^2 \mid m^2 \implies g \mid m.$$

### Motores estructurales verificados en Lean 4
1. **`teorema_594_dvd_of_sq_dvd_sq_nat`:** Teorema #594 exacto en $\mathbb{N}$.
2. **`motor1_generalizacion_potencia_k`:** generalización a todo exponente no nulo $k \neq 0$: $g^k \mid m^k \implies g \mid m$.
3. **`motor2_equivalencia_bicondicional`:** equivalencia exacta $g^2 \mid m^2 \iff g \mid m$.
4. **`motor3_version_entera_Z`:** levantamiento a enteros con signo $\mathbb{Z}$ mediante `Int.natAbs`.
5. **`motor4_necesidad_k_no_nulo_y_testigos`:** necesidad de $k \neq 0$ ($3^0 \mid 2^0 \land 3 \nmid 2$) y testigos aritméticos $(6, 12)$ y $(17, 51)$.

### Delimitación honesta del alcance
Certifica incondicionalmente la cancelación de divisibilidad de cuadrados en $\mathbb{N}$ y $\mathbb{Z}$ usada en la Sección 8.10. No cierra por sí solo el Nivel 3 global ni el problema $9/9$ para $\omega(E) \ge 4$.

---

## English

### Statement of Theorem #594
**MILO Theorem #594 (`dvd_of_sq_dvd_sq_nat`)** formally certifies that for all $g, m \in \mathbb{N}$, $g^2 \mid m^2 \implies g \mid m$, together with its $k$-th power generalization, biconditional equivalence, lifting to $\mathbb{Z}$, and necessity of $k \neq 0$.

### Honest Scope
Unconditionally certifies the square-divisibility cancellation lemma of Section 8.10. Does not by itself close global $N_3$ or the $9/9$ problem for $\omega(E) \ge 4$.
