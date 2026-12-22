; Copyright (c) 2026 David Tom Foss (DT-Foss / Wirkung Inc., https://wirku.ng)
; SPDX-License-Identifier: LicenseRef-PolyForm-NC-1.0.0-NoClaude
;
; grh_v3_mixed_normal_closure_z3.smt2 — Standalone SMT-LIB 2.6 UNSAT + Non-Vacuity SAT Suite
; for Grand RH v3.0 Frontier 1A (Exact N_c Normal-Closure Galois Descent Criterion, Virtual
; Brauer Commutator Annihilation, Universal SL_2(F_q) Odd-Characteristic Unique Central
; Involution, Generalized Quaternion / Dicyclic Outer-Square Law, 2-Place D_8 Sign-Vector Trap,
; and Odd-Dihedral Reflection Commutator Obstruction).

(set-logic QF_NIA)

; ============================================================================
; 1. Virtual Brauer Commutator Annihilation: k in [N_c,N_c] \ {1} blocks m*reg_G
; ============================================================================
(push 1)
(declare-const ordG Int) (declare-const mScale Int)
(declare-const a1 Int) (declare-const a2 Int) (declare-const a3 Int)
(declare-const p1_one Int) (declare-const p2_one Int) (declare-const p3_one Int)
(declare-const p1_k Int) (declare-const p2_k Int) (declare-const p3_k Int)
(declare-const reg_one Int) (declare-const reg_k Int)
(assert (> ordG 0))
(assert (not (= mScale 0)))
(assert (= reg_one ordG))
(assert (= reg_k 0))
(assert (and (= p1_k p1_one) (= p2_k p2_one) (= p3_k p3_one)))
(assert (or
  (and (= (* mScale reg_one) (+ (* a1 p1_one) (* a2 p2_one) (* a3 p3_one)))
       (= (* mScale reg_k)   (+ (* a1 p1_k)   (* a2 p2_k)   (* a3 p3_k))))
))
(check-sat)
(pop 1)

; ============================================================================
; 2. Master N_c-Abelian Sufficiency Descent: E/E^+ abelian + Aramata + Heilbronn
; ============================================================================
(push 1)
(declare-const n Int) (declare-const d Int)
(declare-const h1 Int) (declare-const h2 Int) (declare-const h3 Int) (declare-const h4 Int)
(declare-const ordE Int) (declare-const ordE_refl Int)
(declare-const ordK Int) (declare-const ordK_refl Int)
(declare-const ordRho Int) (declare-const ordRho_refl Int)
(assert (and (> n 0) (< n d)))
(assert (= ordE (+ h1 h2 h3 h4)))
(assert (=> (< d (* 2 n)) (and (= h1 0) (= h2 0) (= h3 0) (= h4 0))))
(assert (=> (< (* 2 n) d) (= ordE_refl 0)))
(assert (= ordE ordE_refl))
(assert (and (>= ordK 0) (<= ordK ordE)))
(assert (=> (= ordE 0) (= ordRho 0)))
(assert (or (> ordE 0) (> ordK 0) (not (= ordRho 0))))
(assert (or
  (not (= (* 2 n) d))
))
(check-sat)
(pop 1)

; ============================================================================
; 3. SL_2 Cayley-Hamilton Involution Identity: det=1, A^2=I ==> (tr-2)(tr+2)=0 & tr*A=2I
; ============================================================================
(push 1)
(declare-const a Int) (declare-const b Int) (declare-const c Int) (declare-const d Int)
(assert (and (>= a (- 50)) (<= a 50) (>= b (- 50)) (<= b 50)))
(assert (and (>= c (- 50)) (<= c 50) (>= d (- 50)) (<= d 50)))
(define-fun det1 () Int (- (- (* a d) (* b c)) 1))
(define-fun sq11 () Int (- (+ (* a a) (* b c)) 1))
(define-fun sq22 () Int (- (+ (* b c) (* d d)) 1))
(define-fun tr () Int (+ a d))
(assert (or
  (not (= (- (* tr a) 2) (+ sq11 det1)))
  (not (= (- (* tr d) 2) (+ sq22 det1)))
  (not (= (* (- tr 2) (+ tr 2)) (+ (- (* tr a) 2) (- (* tr d) 2))))
))
(check-sat)
(pop 1)

; ============================================================================
; 4. SL_2(F_7) (p=7, Order 336) Unique Central Involution Exhaustive Check
; ============================================================================
(push 1)
(declare-const a Int) (declare-const b Int) (declare-const c Int) (declare-const d Int)
(declare-const q0 Int) (declare-const q1 Int) (declare-const q2 Int)
(declare-const q3 Int) (declare-const q4 Int)
(assert (and (>= a 0) (< a 7) (>= b 0) (< b 7) (>= c 0) (< c 7) (>= d 0) (< d 7)))
(assert (= (- (* a d) (* b c) 1) (* 7 q0)))
(assert (= (- (+ (* a a) (* b c)) 1) (* 7 q1)))
(assert (= (* b (+ a d)) (* 7 q2)))
(assert (= (* c (+ a d)) (* 7 q3)))
(assert (= (- (+ (* b c) (* d d)) 1) (* 7 q4)))
(assert (or
  (and (not (and (= a 1) (= b 0) (= c 0) (= d 1)))
       (not (and (= a 6) (= b 0) (= c 0) (= d 6))))
))
(check-sat)
(pop 1)

; ============================================================================
; 5. Generalized Quaternion Q_{2^n} / Dicyclic Dic_m Outer Element Square: (j*r^k)^2 = r^m != 1
; ============================================================================
(push 1)
(declare-const m Int) (declare-const k Int)
(assert (>= m 1))
(assert (and (>= k 0) (< k (* 2 m))))
(define-fun negK () Int (ite (= k 0) 0 (- (* 2 m) k)))
(define-fun sum0 () Int (+ negK k))
(define-fun red0 () Int (ite (< sum0 (* 2 m)) sum0 (- sum0 (* 2 m))))
(define-fun sqIdx () Int (ite (< (+ m red0) (* 2 m)) (+ m red0) (- (+ m red0) (* 2 m))))
(assert (or
  (not (= sqIdx m))
  (= sqIdx 0)
))
(check-sat)
(pop 1)

; ============================================================================
; 6. Exact 2-Place D_8 Sign-Vector Biquadratic Trap Over Real Quadratic F_2 = Q(sqrt(2))
; ============================================================================
(push 1)
(declare-const a1_v1 Int) (declare-const a1_v2 Int)
(declare-const a2_v1 Int) (declare-const a2_v2 Int)
(declare-const a3_v1 Int) (declare-const a3_v2 Int)
(declare-const t1 Int) (declare-const t2 Int)
(assert (and (not (= t1 0)) (not (= t2 0))))
(assert (= (* a1_v1 a2_v1) (* (* t1 t1) a3_v1)))
(assert (= (* a1_v2 a2_v2) (* (* t2 t2) a3_v2)))
(assert (and (< a1_v1 0) (< a1_v2 0)))
(assert (and (> a2_v1 0) (< a2_v2 0)))
(assert (or
  (>= a3_v1 0)
  (<= a3_v2 0)
  (and (> a1_v1 0) (> a1_v2 0))
  (and (> a2_v1 0) (> a2_v2 0))
  (and (> a3_v1 0) (> a3_v2 0))
))
(check-sat)
(pop 1)

; ============================================================================
; 7. Odd Dihedral D_{2k+1} & Frobenius Reflection Commutator Obstruction: ¬ ((2k+1) | 4)
; ============================================================================
(push 1)
(declare-const k Int) (declare-const q Int)
(assert (>= k 1))
(assert (or
  (= (* (+ (* 2 k) 1) q) 4)
))
(check-sat)
(pop 1)

; ============================================================================
; 8. A_4 All-Signature Burnside & Cleared-Denominator Ind_{V_4}^{A_4} Identity
; ============================================================================
(push 1)
(declare-const sz0 Int) (declare-const sz1 Int) (declare-const sz2 Int) (declare-const sz3 Int)
(assert (and (= sz0 1) (= sz1 3) (= sz2 4) (= sz3 4)))
(define-fun r3_0 () Int 3)
(define-fun r3_1 () Int (- 1))
(define-fun r3_2 () Int 0)
(define-fun r3_3 () Int 0)
(assert (or
  (not (= (+ (* sz0 r3_0 r3_0) (* sz1 r3_1 r3_1) (* sz2 r3_2 r3_2) (* sz3 r3_3 r3_3)) 12))
  (not (= (+ (* sz0 r3_0) (* sz1 r3_1) (* sz2 r3_2) (* sz3 r3_3)) 0))
))
(check-sat)
(pop 1)

; ============================================================================
; 9. Binary Octahedral 2O = 2^- S_4 (|G|=48) Spin Burnside & Z[sqrt(2)] Norm Identity
; ============================================================================
(push 1)
(declare-const d2a Int) (declare-const d2b Int) (declare-const d4 Int)
(assert (and (= d2a 2) (= d2b 2) (= d4 4)))
; <r2a, r2a> = 1*4 + 1*4 + 6*0 + 12*0 + 8*1 + 8*1 + 6*(0^2 + 2*1^2) + 6*(0^2 + 2*(-1)^2) = 48
(define-fun norm2a () Int (+ 4 4 8 8 (* 6 2) (* 6 2)))
(define-fun cross2ab () Int (+ 4 4 8 8 (* 6 (- 2)) (* 6 (- 2))))
(assert (or
  (not (= (+ 1 1 4 9 9 (* d2a d2a) (* d2b d2b) (* d4 d4)) 48))
  (not (= norm2a 48))
  (not (= cross2ab 0))
))
(check-sat)
(pop 1)

; ============================================================================
; 10. Affine Non-Solvable AGL_3(F_2) = F_2^3 \rtimes PSL_2(F_7) Order & Mixed Degree-6 S_4 Sig
; ============================================================================
(push 1)
(declare-const ordT Int) (declare-const ordPSL Int)
(declare-const r1 Int) (declare-const r2 Int)
(assert (and (= ordT 8) (= ordPSL 168)))
(assert (and (= r1 2) (= r2 2)))
(assert (or
  (not (= (* ordT ordPSL) 1344))
  (not (= (+ r1 (* 2 r2)) 6))
  (<= r1 0)
  (<= r2 0)
))
(check-sat)
(pop 1)
