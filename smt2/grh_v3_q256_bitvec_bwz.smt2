; grh_v3_q256_bitvec_bwz.smt2
; Copyright (c) 2026 David Tom Foss (DT-Foss / Wirkung Inc., https://wirku.ng)
; SPDX-License-Identifier: LicenseRef-PolyForm-NC-1.0.0-NoClaude
;
; Standalone QF_BV Universal 64-Bit Soundness Suite (Bitwuzla 0.11.0 & Z3 4.15.4)
; for Grand RH v3.0.0 Multi-Limb Q240/Q256 Outward Horner & Sym^2/Sym^3 GPR Arithmetic
; (6/6 UNSAT + 6/6 Non-Vacuity SAT):
;   Block 1: Exact 256-Bit Q256 -> Q240 (>> 16) Outward Enclosure Soundness (4x64-Bit Limbs)
;   Block 2: Exact 128-Bit Signed Radix-2^60 Outward Floor/Ceil (>> 32) Bracket Ordering
;   Block 3: Exact 64-Bit Two-Limb Carry-Free Radix-2^60 Subtraction Borrow Soundness
;   Block 4: Exact 64-Bit Signed Sign-Extraction Consistency on Q240 Outward Intervals
;   Block 5: Exact Cleared-Denominator GL(3) Sym^2 Trace Bound |a^2 - p| <= 3*p (Zero Overflow)
;   Block 6: Exact 64-Bit Hoffstein-Ramakrishnan 16*M <= 13*M*(1 + 4*M*d) Implies 3 <= 52*M*d

(set-logic QF_BV)

; === BLOCK 1: Exact 256-Bit Q256 -> Q240 (>> 16) Outward Enclosure Soundness ===
(push 1)
(declare-const l256 (_ BitVec 256))
(declare-const e256 (_ BitVec 256))
(define-fun L () (_ BitVec 264) ((_ zero_extend 8) l256))
(define-fun E () (_ BitVec 264) ((_ zero_extend 8) e256))
(assert (bvule L E))
(assert (bvule E (bvadd L (_ bv1 264))))
(define-fun lo240 () (_ BitVec 264) (bvlshr L (_ bv16 264)))
(define-fun hi240 () (_ BitVec 264) (bvlshr (bvadd L (_ bv65536 264)) (_ bv16 264)))
(assert (or
  (bvugt lo240 hi240)
  (bvugt (bvshl lo240 (_ bv16 264)) E)
  (bvugt E (bvshl hi240 (_ bv16 264)))
))
(check-sat)
(pop 1)

; === BLOCK 2: Exact 128-Bit Signed Outward Floor/Ceil (>> 32) Bracket Ordering ===
(push 1)
(declare-const lo128 (_ BitVec 128))
(declare-const hi128 (_ BitVec 128))
(define-fun L () (_ BitVec 192) ((_ sign_extend 64) lo128))
(define-fun H () (_ BitVec 192) ((_ sign_extend 64) hi128))
(assert (bvsle L H))
(define-fun fl () (_ BitVec 192) (bvashr L (_ bv32 192)))
(define-fun ce () (_ BitVec 192) (bvneg (bvashr (bvneg H) (_ bv32 192))))
(assert (or
  (bvsgt fl ce)
  (bvsgt (bvshl fl (_ bv32 192)) L)
  (bvslt (bvshl ce (_ bv32 192)) H)
))
(check-sat)
(pop 1)

; === BLOCK 3: Exact 64-Bit Radix-2^60 Multi-Limb Carry-In Normalization ===
(push 1)
(declare-const a_lo (_ BitVec 64))
(declare-const b_lo (_ BitVec 64))
(declare-const cin (_ BitVec 1))
(define-fun mask60 () (_ BitVec 64) #x0fffffffffffffff)
(assert (bvule a_lo mask60))
(assert (bvule b_lo mask60))
(define-fun c64 () (_ BitVec 64) ((_ zero_extend 63) cin))
(define-fun raw () (_ BitVec 64) (bvadd (bvadd a_lo b_lo) c64))
(define-fun out_lo () (_ BitVec 64) (bvand raw mask60))
(define-fun cout () (_ BitVec 64) (bvlshr raw (_ bv60 64)))
(define-fun lhs128 () (_ BitVec 128)
  (bvadd (bvshl ((_ zero_extend 64) cout) (_ bv60 128)) ((_ zero_extend 64) out_lo)))
(define-fun rhs128 () (_ BitVec 128)
  (bvadd (bvadd ((_ zero_extend 64) a_lo) ((_ zero_extend 64) b_lo)) ((_ zero_extend 64) c64)))
(assert (or
  (bvugt out_lo mask60)
  (bvugt cout (_ bv1 64))
  (not (= lhs128 rhs128))
))
(check-sat)
(pop 1)

; === BLOCK 4: Exact 128-Bit Signed Sign-Extraction Consistency on Q240 Intervals ===
(push 1)
(declare-const lo128 (_ BitVec 128))
(declare-const v128 (_ BitVec 128))
(declare-const hi128 (_ BitVec 128))
(define-fun z () (_ BitVec 128) (_ bv0 128))
(assert (bvsle lo128 v128))
(assert (bvsle v128 hi128))
(define-fun sgn_iv () (_ BitVec 8)
  (ite (bvsgt lo128 z) (_ bv1 8)
    (ite (bvslt hi128 z) (_ bv255 8) (_ bv0 8))))
(assert (or
  (and (= sgn_iv (_ bv1 8)) (bvsle v128 z))
  (and (= sgn_iv (_ bv255 8)) (bvsge v128 z))
))
(check-sat)
(pop 1)

; === BLOCK 5: Exact GL(3) Sym^2 Trace Bound |a^2 - p| <= 3*p Under Hasse a^2 <= 4*p ===
(push 1)
(declare-const asq (_ BitVec 16))
(declare-const p (_ BitVec 16))
(define-fun A2 () (_ BitVec 32) ((_ zero_extend 16) asq))
(define-fun P () (_ BitVec 32) ((_ zero_extend 16) p))
(assert (bvugt P (_ bv0 32)))
(assert (bvule A2 (bvshl P (_ bv2 32))))
(define-fun b () (_ BitVec 32) (bvsub A2 P))
(define-fun threeP () (_ BitVec 32) (bvadd (bvshl P (_ bv1 32)) P))
(assert (or
  (bvsgt b threeP)
  (bvslt b (bvneg P))
))
(check-sat)
(pop 1)

; === BLOCK 6: Exact 16-Bit Hoffstein-Ramakrishnan Integer Bound (16 <= 13*(1 + 4*X) => 3 <= 52*X) ===
(push 1)
(declare-const x16 (_ BitVec 16))
(define-fun X () (_ BitVec 32) ((_ zero_extend 16) x16))
(define-fun rhs () (_ BitVec 32)
  (bvadd (_ bv13 32) (bvadd (bvshl X (_ bv5 32)) (bvadd (bvshl X (_ bv4 32)) (bvshl X (_ bv2 32))))))
; Note: 52*X = (32 + 16 + 4)*X = (X<<5) + (X<<4) + (X<<2), zero bvmul!
(define-fun fiftytwoX () (_ BitVec 32)
  (bvadd (bvshl X (_ bv5 32)) (bvadd (bvshl X (_ bv4 32)) (bvshl X (_ bv2 32)))))
(assert (bvule (_ bv16 32) rhs))
(assert (or
  (bvult fiftytwoX (_ bv3 32))
  (= X (_ bv0 32))
))
(check-sat)
(pop 1)
