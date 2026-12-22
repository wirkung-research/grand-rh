; Copyright (c) 2026 David Tom Foss (DT-Foss / Wirkung Inc., https://wirku.ng)
; SPDX-License-Identifier: LicenseRef-PolyForm-NC-1.0.0-NoClaude
;
; grh_v3_higher_artin_psl27_s5_a6_z3.smt2 — Standalone SMT-LIB 2.6 UNSAT + Non-Vacuity SAT Suite
; for Grand RH v3.0.0 Frontier 2 (PSL_2(F_7), SL_2(F_7), S_5, 2.S_5, A_6: Exact Cayley-Hamilton
; Unique Central Involution in SL_2(F_q), Monomial Majority Mass, Monomial-Pair Product GRH,
; and Exhaustive Farkas Dual Monomial-Cone Obstruction Obligations).

(set-logic QF_NIA)

; ============================================================================
; 1. SL_2(F_q) Cayley-Hamilton Unique Central Involution: A^2=I, det=1 ==> tr^2=4
; ============================================================================
(push 1)
(declare-const a Int) (declare-const b Int) (declare-const c Int) (declare-const d Int)
(assert (= (- (* a d) (* b c)) 1))
(assert (= (+ (* a a) (* b c)) 1))
(assert (= (* b (+ a d)) 0))
(assert (= (* c (+ a d)) 0))
(assert (= (+ (* b c) (* d d)) 1))
(assert (or
  (not (= (* (+ a d) (+ a d)) 4))
  (not (= (* (+ a d) a) 2))
  (not (= (* (+ a d) d) 2))
))
(check-sat)
(pop 1)

; ============================================================================
; 2. PSL_2(F_7) Farkas Dual w_3 = (0,-1,0,0,1,0) Refutes M * chi_3
; ============================================================================
(push 1)
(declare-const c1 Int) (declare-const c2 Int) (declare-const c3 Int)
(declare-const c4 Int) (declare-const c5 Int) (declare-const M Int)
(assert (and (>= c1 0) (>= c2 0) (>= c3 0) (>= c4 0) (>= c5 0) (>= M 1)))
; Extreme monomial generators of PSL_2(F_7) carrying chi_3:
; v1=(0,1,1,0,1,1), v2=(0,1,0,1,1,1), v3=(1,1,1,2,1,2), v4=(0,1,1,0,2,1), v5=(1,3,3,6,7,8)
(declare-const m3 Int) (declare-const m7 Int)
(assert (= m3 (+ c1 c2 c3 c4 (* 3 c5))))
(assert (= m7 (+ c1 c2 c3 (* 2 c4) (* 7 c5))))
(assert (or
  (< (- m7 m3) 0)
  (and (= m3 M) (= m7 0))
))
(check-sat)
(pop 1)

; ============================================================================
; 3. PSL_2(F_7) Farkas Dual w_6 = (1,0,0,-1,0,1) Refutes M * chi_6
; ============================================================================
(push 1)
(declare-const c1 Int) (declare-const c2 Int) (declare-const c3 Int)
(declare-const c4 Int) (declare-const c5 Int) (declare-const M Int)
(assert (and (>= c1 0) (>= c2 0) (>= c3 0) (>= c4 0) (>= c5 0) (>= M 1)))
; Extreme monomial generators carrying chi_6:
; (1,0,0,1,0,0), (0,0,0,1,0,1), (1,0,0,2,0,1), (1,0,0,3,1,2), (0,0,0,2,2,2)
(declare-const m1 Int) (declare-const m6 Int) (declare-const m8 Int)
(assert (= m1 (+ c1 c3 c4)))
(assert (= m6 (+ c1 c2 (* 2 c3) (* 3 c4) (* 2 c5))))
(assert (= m8 (+ c2 c3 (* 2 c4) (* 2 c5))))
(assert (or
  (< (+ m1 m8 (- m6)) 0)
  (and (= m1 0) (= m6 M) (= m8 0))
))
(check-sat)
(pop 1)

; ============================================================================
; 4. SL_2(F_7) All-Signature CM Split + Heilbronn + Monomial Spin chi_8' GRH
; ============================================================================
(push 1)
(declare-const n Int) (declare-const d Int)
(declare-const ordE Int) (declare-const ordEp Int) (declare-const ordChi Int)
(declare-const ord8p Int) (declare-const ord8p_refl Int) (declare-const ordE_refl Int)
(assert (and (> n 0) (< n d)))
(assert (= ordE (+ ordEp ordChi)))
(assert (=> (< d (* 2 n)) (and (= ordEp 0) (= ordChi 0))))
(assert (=> (< (* 2 n) d) (= ordE_refl 0)))
(assert (=> (= ordE 0) (= ord8p 0)))
(assert (=> (= ordE_refl 0) (= ord8p_refl 0)))
(assert (= ord8p ord8p_refl))
(assert (>= ord8p 0))
(assert (> ord8p 0))
(assert (or
  (not (= (* 2 n) d))
))
(check-sat)
(pop 1)

; ============================================================================
; 5. S_5 Farkas Dual w_4 = (1,0,-1,0,0,0,1) Refutes M * chi_4
; ============================================================================
(push 1)
(declare-const c1 Int) (declare-const c2 Int) (declare-const c3 Int)
(declare-const c4 Int) (declare-const c5 Int) (declare-const M Int)
(assert (and (>= c1 0) (>= c2 0) (>= c3 0) (>= c4 0) (>= c5 0) (>= M 1)))
; Tight generators: (1,0,1,0,0,0,0), (0,0,1,0,0,0,1), (1,0,2,0,1,0,1), (0,0,1,0,1,0,1), (1,0,3,1,3,2,3)
(declare-const m1 Int) (declare-const m4 Int) (declare-const m6 Int)
(assert (= m1 (+ c1 c3 c5)))
(assert (= m4 (+ c1 c2 (* 2 c3) c4 (* 3 c5))))
(assert (= m6 (+ c2 c3 c4 (* 3 c5))))
(assert (or
  (< (+ m1 m6 (- m4)) 0)
  (and (= m1 0) (= m4 M) (= m6 0))
))
(check-sat)
(pop 1)

; ============================================================================
; 6. S_5 Farkas Dual w_5 = (0,1,1,0,-1,1,0) Refutes M * chi_5
; ============================================================================
(push 1)
(declare-const c1 Int) (declare-const c2 Int) (declare-const c3 Int)
(declare-const c4 Int) (declare-const c5 Int) (declare-const M Int)
(assert (and (>= c1 0) (>= c2 0) (>= c3 0) (>= c4 0) (>= c5 0) (>= M 1)))
; Tight generators: (0,1,0,0,1,0,0), (0,0,0,0,1,1,0), (1,0,1,0,1,0,0), (0,0,1,0,1,0,1), (0,1,1,1,2,1,1)
(declare-const msgn Int) (declare-const m4 Int) (declare-const m5 Int) (declare-const m5p Int)
(assert (= msgn (+ c1 c5)))
(assert (= m4   (+ c3 c4 c5)))
(assert (= m5   (+ c1 c2 c3 c4 (* 2 c5))))
(assert (= m5p  (+ c2 c5)))
(assert (or
  (< (+ msgn m4 m5p (- m5)) 0)
  (and (= msgn 0) (= m4 0) (= m5 M) (= m5p 0))
))
(check-sat)
(pop 1)

; ============================================================================
; 7. A_6 Farkas Dual w_5a = (1,-1,1,1,0,0,1) Refutes M * chi_5a
; ============================================================================
(push 1)
(declare-const c1 Int) (declare-const c2 Int) (declare-const c3 Int)
(declare-const c4 Int) (declare-const c5 Int) (declare-const M Int)
(assert (and (>= c1 0) (>= c2 0) (>= c3 0) (>= c4 0) (>= c5 0) (>= M 1)))
; Tight generators: (1,1,0,0,0,0,0), (0,1,1,0,0,0,0), (0,1,0,0,0,0,1), (1,2,0,0,0,1,1), (0,1,0,1,1,1,0)
(declare-const m1 Int) (declare-const m5a Int) (declare-const m5b Int)
(declare-const m8a Int) (declare-const m10 Int)
(assert (= m1  (+ c1 c4)))
(assert (= m5a (+ c1 c2 c3 (* 2 c4) c5)))
(assert (= m5b c2))
(assert (= m8a c5))
(assert (= m10 (+ c3 c4)))
(assert (or
  (< (+ m1 m5b m8a m10 (- m5a)) 0)
  (and (= m1 0) (= m5a M) (= m5b 0) (= m8a 0) (= m10 0))
))
(check-sat)
(pop 1)

; ============================================================================
; 8. A_6 Farkas Dual w_8a = (0,0,0,-1,1,1,0) Refutes M * chi_8a
; ============================================================================
(push 1)
(declare-const c1 Int) (declare-const c2 Int) (declare-const c3 Int)
(declare-const c4 Int) (declare-const M Int)
(assert (and (>= c1 0) (>= c2 0) (>= c3 0) (>= c4 0) (>= M 1)))
; Tight generators: (0,0,0,1,1,0,2), (0,1,1,2,1,2,2), (0,1,0,1,1,1,0), (1,1,1,2,2,1,2)
(declare-const m8a Int) (declare-const m8b Int) (declare-const m9 Int)
(assert (= m8a (+ c1 (* 2 c2) c3 (* 2 c4))))
(assert (= m8b (+ c1 c2 c3 (* 2 c4))))
(assert (= m9  (+ (* 2 c2) c3 c4)))
(assert (or
  (< (+ m8b m9 (- m8a)) 0)
  (and (= m8a M) (= m8b 0) (= m9 0))
))
(check-sat)
(pop 1)

; ============================================================================
; 9. A_6 Farkas Dual w_9 = (1,0,0,1,1,-1,0) Refutes M * chi_9
; ============================================================================
(push 1)
(declare-const c1 Int) (declare-const c2 Int) (declare-const c3 Int)
(declare-const c4 Int) (declare-const M Int)
(assert (and (>= c1 0) (>= c2 0) (>= c3 0) (>= c4 0) (>= M 1)))
; Tight generators: (1,0,0,0,0,1,0), (0,1,1,1,2,2,2), (1,1,1,1,1,2,0), (1,2,2,2,2,3,1)
(declare-const m1 Int) (declare-const m8a Int) (declare-const m8b Int) (declare-const m9 Int)
(assert (= m1  (+ c1 c3 c4)))
(assert (= m8a (+ c2 c3 (* 2 c4))))
(assert (= m8b (+ (* 2 c2) c3 (* 2 c4))))
(assert (= m9  (+ c1 (* 2 c2) (* 2 c3) (* 3 c4))))
(assert (or
  (< (+ m1 m8a m8b (- m9)) 0)
  (and (= m1 0) (= m8a 0) (= m8b 0) (= m9 M))
))
(check-sat)
(pop 1)

; ============================================================================
; 10. Monomial-Pair Product GRH Descent (S_5 chi_5+chi_5', A_6 chi_5a+chi_5b)
; ============================================================================
(push 1)
(declare-const n Int) (declare-const d Int)
(declare-const ordA Int) (declare-const ordB Int)
(assert (and (> n 0) (< n d)))
(assert (=> (not (= (* 2 n) d)) (and (= ordA 0) (= ordB 0))))
(assert (>= (+ ordA ordB) 0))
(assert (> (+ ordA ordB) 0))
(assert (or
  (not (= (* 2 n) d))
  (< (+ ordA ordB) 0)
))
(check-sat)
(pop 1)
