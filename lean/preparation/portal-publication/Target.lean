import Mathlib

/-
Copyright 2026 The Formal Conjectures Authors.
SPDX-License-Identifier: Apache-2.0

The encoding and graph specification are adapted from Formal Conjectures,
FormalConjecturesForMathlib/Computability/BitstringEncoding.lean and
FormalConjectures/ErdosProblems/78.lean, commit 9bc65daced6ad17f08f3fada894af359ce75c38b.
-/

open Filter

private def erdos78Delimit : List Bool → List Bool
  | [] => [false]
  | b :: bs => true :: b :: erdos78Delimit bs

private def erdos78Encode (input : List Bool × ℕ × ℕ) : List Bool :=
  erdos78Delimit ((input.1.map fun b => erdos78Delimit [b]).flatten) ++
    (erdos78Delimit (Computability.encodeNat input.2.1) ++
      Computability.encodeNat input.2.2)

def wishpool_target_prop : Prop :=
  ∃ c > (0 : ℝ), ∃ adj : List Bool × ℕ × ℕ → Bool,
    Nonempty (Turing.TM2ComputableInPolyTime erdos78Encode (fun b : Bool => [b]) adj) ∧
      ∀ᶠ n : ℕ in atTop,
        let G : SimpleGraph (Fin n) :=
          SimpleGraph.fromRel fun u v => adj (List.replicate n true, u.val, v.val)
        let k := ⌈c * Real.log (n : ℝ)⌉₊
        G.CliqueFree k ∧ Gᶜ.CliqueFree k
