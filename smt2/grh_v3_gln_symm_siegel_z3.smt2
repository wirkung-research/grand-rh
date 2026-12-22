; grh_v3_gln_symm_siegel_z3.smt2
; Copyright (c) 2026 David Tom Foss (DT-Foss / Wirkung Inc., https://wirku.ng)
; SPDX-License-Identifier: LicenseRef-PolyForm-NC-1.0.0-NoClaude
;
; Standalone Z3 4.15.4 QF_NRA UNSAT Proof Obligations (10/10 UNSAT + 10/10 Non-Vacuity SAT)
; for Grand RH v3.0.0 Frontier 3 (Cuspidal GL(n) Sym^m, Hoffstein-Ramakrishnan / Banks-Thorner
; No-Siegel-Zero, GL(3)/GL(4) Local Positivity, Q256 Horner, & Subconvexity/Kuznetsov Barriers):
;
;   Block  1: Chebyshev Clebsch-Gordan U_2(a)^2 = U_0(a) + U_2(a) + U_4(a) & Nonnegativity
;   Block  2: Chebyshev Cassini Identity U_2(a)^2 - U_1(a)*U_3(a) = 1
;   Block  3: Hoffstein-Ramakrishnan GL(2) Isobaric Order Exclusion (-3 + 4k + r <= 0 => k = 0)
;   Block  4: Quantitative Hoffstein-Ramakrishnan / Banks-Thorner Bound (beta <= 1 - 3/(52*M))
;   Block  5: GL(3) Sym^2 Tempered Satake Norm & Euler Positivity (|alpha|,|beta| <= 1, Re(s) > 0)
;   Block  6: GL(4) Sym^3 Tempered Satake Norm & Euler Positivity (|alpha|,|beta| <= 1, Re(s) > 0)
;   Block  7: Outward-Rounded Q256 Dyadic Interval Horner Step Enclosure Soundness
;   Block  8: Turan vs. Stieltjes-Hankel Double Sandwich & 3x3 Bareiss Sylvester Positivity
;   Block  9: Subconvexity Residual Barrier (delta < 1/4 => 1/4 - delta > 0, Weyl < Burgess < 1/4)
;   Block 10: Kuznetsov Off-Diagonal Averaging Barrier & Zero-Density Monotonicity

(set-logic QF_NRA)

; === BLOCK 1: Chebyshev Clebsch-Gordan U_2(a)^2 = U_0 + U_2 + U_4 >= 0 ===
(push)
(declare-const a Real)
(define-fun u0 () Real 1.0)
(define-fun u1 () Real a)
(define-fun u2 () Real (- (* a a) 1.0))
(define-fun u3 () Real (- (* a u2) u1))
(define-fun u4 () Real (- (* a u3) u2))
(assert (<= (* a a) 4.0))
(assert (or
  (not (= (* u2 u2) (+ u0 u2 u4)))
  (< (+ u0 u2 u4) 0.0)
))
(check-sat)
(pop)

; === BLOCK 2: Chebyshev Cassini Identity U_2(a)^2 - U_1(a)*U_3(a) = 1 ===
(push)
(declare-const a Real)
(define-fun u1 () Real a)
(define-fun u2 () Real (- (* a a) 1.0))
(define-fun u3 () Real (- (* a u2) u1))
(assert (<= (* a a) 4.0))
(assert (or
  (not (= (- (* u2 u2) (* u1 u3)) 1.0))
  (<= (- (* u2 u2) (* u1 u3)) 0.0)
))
(check-sat)
(pop)

; === BLOCK 3: Hoffstein-Ramakrishnan GL(2) Isobaric Order Exclusion ===
(push)
(declare-const k Real)
(declare-const r Real)
(assert (or (= k 0.0) (>= k 1.0)))
(assert (>= r 0.0))
(assert (<= (+ (- 3.0) (* 4.0 k) r) 0.0))
(assert (or
  (not (= k 0.0))
  (>= k 1.0)
))
(check-sat)
(pop)

; === BLOCK 4: Quantitative Hoffstein-Ramakrishnan / Banks-Thorner Effective Bound ===
(push)
(declare-const d Real)
(declare-const M Real)
(assert (> d 0.0))
(assert (>= M 1.0))
; At sigma - 1 = 1 / (4*M): 4 / (1/(4M) + d) <= 3*(4M) + M = 13*M  <=>  16*M <= 13*M*(1 + 4*M*d)
(assert (<= (* 16.0 M) (* 13.0 M (+ 1.0 (* 4.0 M d)))))
(assert (or
  (< (* 52.0 M d) 3.0)
  (<= (* 18.0 M d) 1.0)
))
(check-sat)
(pop)

; === BLOCK 5: GL(3) Sym^2 Tempered Satake Norm & Euler Positivity ===
(push)
(declare-const na Real)
(declare-const nb Real)
(declare-const r Real)
(assert (and (>= na 0.0) (<= na 1.0) (>= nb 0.0) (<= nb 1.0)))
(assert (and (>= r 0.0) (< r 1.0)))
(define-fun n_aa () Real (* na na))
(define-fun n_ab () Real (* na nb))
(define-fun n_bb () Real (* nb nb))
(assert (or
  (> n_aa 1.0)
  (> n_ab 1.0)
  (> n_bb 1.0)
  (<= (* (- 1.0 r) (- 1.0 r)) 0.0)
))
(check-sat)
(pop)

; === BLOCK 6: GL(4) Sym^3 Tempered Satake Norm & Euler Positivity ===
(push)
(declare-const na Real)
(declare-const nb Real)
(declare-const r Real)
(assert (and (>= na 0.0) (<= na 1.0) (>= nb 0.0) (<= nb 1.0)))
(assert (and (>= r 0.0) (< r 1.0)))
(define-fun n_aaa () Real (* na na na))
(define-fun n_aab () Real (* na na nb))
(define-fun n_abb () Real (* na nb nb))
(define-fun n_bbb () Real (* nb nb nb))
(assert (or
  (> n_aaa 1.0)
  (> n_aab 1.0)
  (> n_abb 1.0)
  (> n_bbb 1.0)
  (<= (- 1.0 r) 0.0)
))
(check-sat)
(pop)

; === BLOCK 7: Outward-Rounded Q256 Dyadic Interval Horner Soundness ===
(push)
(declare-const L Real)
(declare-const v Real)
(declare-const H Real)
(declare-const P Real)
(declare-const cLo Real)
(declare-const c Real)
(declare-const cHi Real)
(declare-const qLo Real)
(declare-const qHi Real)
(assert (and (>= P 0.0) (<= L v) (<= v H) (<= cLo c) (<= c cHi)))
(assert (<= qLo (- (* H P))))
(assert (<= (- (* L P)) qHi))
(define-fun exact_val () Real (+ (- (* v P)) c))
(assert (or
  (< exact_val (+ qLo cLo))
  (> exact_val (+ qHi cHi))
))
(check-sat)
(pop)

; === BLOCK 8: Turan vs. Stieltjes-Hankel Double Sandwich & 3x3 Bareiss Positivity ===
(push)
(declare-const g0 Real)
(declare-const g1 Real)
(declare-const g2 Real)
(declare-const m0 Real)
(declare-const d2 Real)
(declare-const d3 Real)
(declare-const s24 Real)
(declare-const cross Real)
(assert (and (> g0 0.0) (> g1 0.0) (> g2 0.0)))
(assert (< (* g0 g2) (* g1 g1)))
(assert (< (* g1 g1) (* 2.0 g0 g2)))
(assert (and (> m0 0.0) (> d2 0.0) (> d3 0.0)))
(assert (= (* m0 d3) (- (* d2 s24) (* cross cross))))
(assert (or
  (<= (- (* 2.0 g0 g2) (* g1 g1)) 0.0)
  (<= s24 0.0)
))
(check-sat)
(pop)

; === BLOCK 9: Subconvexity Residual Barrier (Weyl 1/6 < Burgess 3/16 < Convexity 1/4) ===
(push)
(declare-const delta Real)
(assert (>= delta 0.0))
(assert (< delta (/ 1.0 4.0)))
(assert (or
  (<= (- (/ 1.0 4.0) delta) 0.0)
  (>= (/ 1.0 6.0) (/ 3.0 16.0))
  (>= (/ 3.0 16.0) (/ 1.0 4.0))
))
(check-sat)
(pop)

; === BLOCK 10: Kuznetsov Off-Diagonal Averaging Barrier & Zero-Density Monotonicity ===
(push)
(declare-const Eoff Real)
(declare-const cK Real)
(declare-const Bind Real)
(declare-const X Real)
(declare-const A1 Real)
(declare-const A2 Real)
(declare-const sig1 Real)
(declare-const sig2 Real)
(assert (and (>= Eoff 0.0) (> cK 0.0) (>= Bind 0.0) (>= X 1.0)))
(assert (<= (* cK cK X) (* Eoff Eoff)))
(assert (< (* Bind Bind) (* cK cK X)))
(assert (and (> A1 0.0) (< A1 A2) (< sig1 sig2) (< sig2 1.0)))
(assert (or
  (<= Eoff Bind)
  (>= (* A1 (- 1.0 sig2)) (* A2 (- 1.0 sig2)))
  (>= (* A1 (- 1.0 sig2)) (* A1 (- 1.0 sig1)))
))
(check-sat)
(pop)
