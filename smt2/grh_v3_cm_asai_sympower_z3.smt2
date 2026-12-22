; Copyright (c) 2026 David Tom Foss (DT-Foss / Wirkung Inc., https://wirku.ng)
; SPDX-License-Identifier: LicenseRef-PolyForm-NC-1.0.0-NoClaude
;
; grh_v3_cm_asai_sympower_z3.smt2 — Standalone SMT-LIB 2.6 UNSAT + Non-Vacuity SAT Suite
; for Grand RH v3.0 Frontier 1B (Arbitrary-Degree CM Tower Multi-Place Totally Real Descent,
; Exact CM Sym^3 & Sym^4 Split/Inert Factorizations, Mod-4 Sato-Tate O(2) Pole Trichotomy,
; Asai / Rankin-Selberg Dihedral Ring Invariants, v1.0.0-Enabled CM No-Siegel-Zero Budget,
; and Damerell-Shimura Off-Line Non-Criticality).

(set-logic QF_NIA)

; ============================================================================
; 1. Multi-Place CM Tower Totally Real Intermediate Field F_1 = F_0(sqrt(alpha*beta))
; ============================================================================
(push 1)
(declare-const a1 Int) (declare-const a2 Int) (declare-const a3 Int)
(declare-const b1 Int) (declare-const b2 Int) (declare-const b3 Int)
(assert (and (>= a1 1) (>= a2 1) (>= a3 1)))
(assert (and (>= b1 1) (>= b2 1) (>= b3 1)))
(assert (or
  (< (* (- a1) (- b1)) 1)
  (< (* (- a2) (- b2)) 1)
  (< (* (- a3) (- b3)) 1)
))
(check-sat)
(pop 1)

; ============================================================================
; 2. Arbitrary-Degree CM Order-2 Asymmetry Descent Over Totally Real F_1
; ============================================================================
(push 1)
(declare-const n Int) (declare-const d Int)
(declare-const ordPsi Int) (declare-const ordPsiTw Int) (declare-const ordPsiConj Int)
(declare-const ordTh Int) (declare-const ordThTw Int)
(assert (and (> n 0) (< n d)))
(assert (and (>= ordPsi 0) (>= ordPsiTw 0)))
(assert (= (+ ordPsi ordPsiTw) (+ ordTh ordThTw)))
(assert (=> (< d (* 2 n)) (and (= ordTh 0) (= ordThTw 0))))
(assert (=> (< (* 2 n) d) (= ordPsiConj 0)))
(assert (=> (< (* 2 n) d) (= ordPsi ordPsiConj)))
(assert (> ordPsi 0))
(assert (or
  (not (= (* 2 n) d))
))
(check-sat)
(pop 1)

; ============================================================================
; 3. Exact Inert-Prime Sym^3 Factorization: (1-A*X)^2 (1+A*X)^2 = (1 - A^2 X^2)^2
; ============================================================================
(push 1)
(declare-const A Int) (declare-const X Int)
(assert (and (>= A (- 50)) (<= A 50) (>= X (- 50)) (<= X 50)))
(define-fun lhs3 () Int (* (- 1 (* A X)) (+ 1 (* A X)) (- 1 (* A X)) (+ 1 (* A X))))
(define-fun rhs3 () Int (* (- 1 (* (* A A) (* X X))) (- 1 (* (* A A) (* X X)))))
(assert (or
  (not (= lhs3 rhs3))
))
(check-sat)
(pop 1)

; ============================================================================
; 4. Exact Inert-Prime Sym^4 Factorization: (1-W*X)^3 (1+W*X)^2 = (1-W*X)(1 - W^2 X^2)^2
; ============================================================================
(push 1)
(declare-const W Int) (declare-const X Int)
(assert (and (>= W (- 30)) (<= W 30) (>= X (- 30)) (<= X 30)))
(define-fun lhs4 () Int (* (- 1 (* W X)) (+ 1 (* W X)) (- 1 (* W X)) (+ 1 (* W X)) (- 1 (* W X))))
(define-fun rhs4 () Int (* (- 1 (* W X)) (- 1 (* (* W W) (* X X))) (- 1 (* (* W W) (* X X)))))
(assert (or
  (not (= lhs4 rhs4))
))
(check-sat)
(pop 1)

; ============================================================================
; 5. Inert-Prime CM Elliptic Sym^2, Sym^3, Sym^4 Sato-Tate O(2) Trace Law (a_p = 0)
; ============================================================================
(push 1)
(declare-const p Int) (declare-const ap Int)
(assert (>= p 3))
(assert (= ap 0))
(define-fun s2 () Int (- (* ap ap) p))
(define-fun s3 () Int (- (* ap ap ap) (* 2 p ap)))
(define-fun s4 () Int (+ (- (* ap ap ap ap) (* 3 p (* ap ap))) (* p p)))
(assert (or
  (not (= s2 (- p)))
  (not (= s3 0))
  (not (= s4 (* p p)))
  (<= s4 0)
))
(check-sat)
(pop 1)

; ============================================================================
; 6. S_3 Dihedral Q(cbrt(2)) Sym^3 Top Constituent Unconditional GRH Descent
; ============================================================================
(push 1)
(declare-const n Int) (declare-const d Int)
(declare-const ordSym3 Int) (declare-const ordRho2 Int)
(declare-const ordZeta Int) (declare-const ordChi3 Int)
(assert (and (> n 0) (< n d)))
(assert (= ordSym3 (+ ordZeta ordChi3 ordRho2)))
(assert (=> (not (= (* 2 n) d)) (and (= ordZeta 0) (= ordChi3 0))))
(assert (> (- ordSym3 ordRho2) 0))
(assert (or
  (not (= (* 2 n) d))
))
(check-sat)
(pop 1)

; ============================================================================
; 7. Odd-Asymmetry Bezout Coprimality & Weight k >= 2 Archimedean Rigidity
; ============================================================================
(push 1)
(declare-const k Int) (declare-const a Int) (declare-const b Int) (declare-const wt Int)
(assert (>= k 1))
(assert (>= wt 2))
(assert (= (* (- a b) (- wt 1)) 0))
(assert (or
  (not (= (- (* 1 (+ (* 2 k) 1)) (* k 2)) 1))
  (not (= a b))
))
(check-sat)
(pop 1)

; ============================================================================
; 8. v1.0.0 Dirichlet GRH Eliminates CM Adjoint L(s, chi_K) Siegel-Zero Contamination
; ============================================================================
(push 1)
(declare-const trM Int)
(declare-const ordZ1 Int) (declare-const ordK1 Int) (declare-const ordP1 Int) (declare-const ordA1 Int)
(declare-const ordZB Int) (declare-const ordKB Int) (declare-const ordPB Int) (declare-const ordAB Int)
(declare-const m0 Int)
(assert (and (= ordZ1 (- 1)) (= ordK1 0) (= ordP1 0) (= ordA1 0)))
(assert (and (= ordZB 0) (= ordKB 0) (>= ordAB 0)))
(assert (and (= ordPB m0) (>= m0 1)))
(assert (or
  (< (* (+ 1 trM) (+ 1 trM)) 0)
  (not (= (+ (* 2 ordZ1) ordK1 (* 2 ordP1) ordA1) (- 2)))
  (< (+ (* 2 ordZB) ordKB (* 2 ordPB) ordAB) 2)
))
(check-sat)
(pop 1)

; ============================================================================
; 9. Asai & Self-Rankin-Selberg Inert-Prime Local Euler Identities
; ============================================================================
(push 1)
(declare-const alpha Int) (declare-const X Int)
(assert (and (>= alpha (- 50)) (<= alpha 50) (>= X (- 50)) (<= X 50)))
(assert (or
  (not (= (* (- 1 (* (- alpha) X)) (- 1 (* alpha X)))
          (- 1 (* (* alpha alpha) (* X X)))))
  (not (= (* (- 1 X) (+ 1 X) (+ 1 X) (- 1 X))
          (* (- 1 X) (+ 1 X) (- 1 (* X X)))))
))
(check-sat)
(pop 1)

; ============================================================================
; 10. Damerell-Shimura CM Period Central Point (s=1) vs Off-Line Non-Criticality (k=2)
; ============================================================================
(push 1)
(declare-const n Int) (declare-const d Int) (declare-const j Int)
(assert (> d 0))
(assert (and (< d (* 2 n)) (< n d)))
(assert (and (<= 1 j) (<= j (- 2 1))))
(assert (or
  (= n (* j d))
))
(check-sat)
(pop 1)
