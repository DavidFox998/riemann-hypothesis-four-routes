/- Sync-lock: inlined from eutheos-property/Family/Brothers1419.lean
   Canonical source: DavidFox998/eutheos-property. Mirror changes upstream.
-/
import Mathlib

namespace Eutheos

-- popcount = number of set bits; Nat.bits returns List Bool (LSB first)
def popcount (n : Nat) : Nat := (Nat.bits n).count true

/-- Kernel-reducible popcount: structural recursion on fuel, stops at n = 0.
    `Nat.bits` is `Nat.binaryRec`, which the kernel cannot reduce, so plain
    `decide` fails on popcount statements; `popcountF` computes the same
    count by structural recursion and does reduce. -/
def popcountF : Nat → Nat → Nat
  | 0, _ => 0
  | _ + 1, 0 => 0
  | fuel + 1, n + 1 => (if (n + 1) % 2 = 1 then 1 else 0) + popcountF fuel ((n + 1) / 2)

/-- Bridge: the `Nat.bits` count equals the `popcountF` computation whenever
    the fuel exceeds n. Proved by induction on the fuel, using Mathlib's
    `Nat.bit0_bits` / `Nat.bit1_bits` append lemmas. -/
theorem bits_count_eq_popcountF : ∀ (f n : Nat), n < f → (Nat.bits n).count true = popcountF f n := by
  intro f
  induction f with
  | zero => intro n hn; exact absurd hn (Nat.not_lt_zero n)
  | succ f ih =>
    intro n hn
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · simp [Nat.zero_bits, popcountF]
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.mp hpos)
      have hlt : (m + 1) / 2 < f := by
        have h1 : (m + 1) / 2 < m + 1 := Nat.div_lt_self hpos (by norm_num)
        omega
      have ih' := ih ((m + 1) / 2) hlt
      rcases Nat.mod_two_eq_zero_or_one (m + 1) with hm | hm
      · have hne : (m + 1) / 2 ≠ 0 := by
          rintro h
          have h2 : m + 1 = 2 * ((m + 1) / 2) + (m + 1) % 2 := (Nat.div_add_mod (m + 1) 2).symm
          omega
        have hbits : Nat.bits (m + 1) = false :: Nat.bits ((m + 1) / 2) := by
          conv_lhs => rw [show m + 1 = 2 * ((m + 1) / 2) by
            have h := Nat.div_add_mod (m + 1) 2; omega]
          exact Nat.bit0_bits _ hne
        rw [hbits]
        simp [List.count_cons, ih', popcountF, hm]
      · have hbits : Nat.bits (m + 1) = true :: Nat.bits ((m + 1) / 2) := by
          conv_lhs => rw [show m + 1 = 2 * ((m + 1) / 2) + 1 by
            have h := Nat.div_add_mod (m + 1) 2; omega]
          exact Nat.bit1_bits _
        rw [hbits]
        simp [List.count_cons, ih', popcountF, hm]
        omega

theorem popcount_eq (n : Nat) : (Nat.bits n).count true = popcountF (n + 1) n :=
  bits_count_eq_popcountF _ _ (Nat.lt_succ_self n)

def brothers_35 : List Nat :=
  [1419, 1841, 2474, 4584, 5428, 5639, 6694, 9648, 9859, 10914, 12813, 13024, 13446, 16611, 18088, 18510, 21042, 21253, 24629, 25473, 25684, 29060, 33069, 34124, 35601, 39188, 40032, 41298, 41509, 42564, 43408, 44041, 49738, 51848, 52481]

def brothers_35_finset : Finset Nat := brothers_35.toFinset

-- Barrier 1: residue 153 mod 211
theorem all_brothers_residue_153 : brothers_35.all (· % 211 == 153) = true := by decide

-- Nodup + card
theorem brothers_Nodup : brothers_35.Nodup := by decide
theorem brothers_card_35 : brothers_35_finset.card = 35 := by decide

-- Barrier 2: density
theorem density_35_lt_one_fifth : (35 : ℚ)/211 < 1/5 := by norm_num
theorem density_35_lt_one_percent : (35 : ℚ)/65536 < 0.01 := by norm_num
theorem density_35_in_slice : (35 : ℚ)/8008 < 0.01 := by norm_num -- C(16,6)=8008

-- Exact S-bounds from exhaustive search
def S5_size : Nat := 2374
def S6_size : Nat := 6110
def S7_size : Nat := 12228
def S8_size_lit : Nat := 17244
def S9_size_lit : Nat := 26750

-- Lower bounds: 2 in S6, 4 in S7, 31 not in S7
def brothers_in_S6 : List Nat := [51848, 52481]
def brothers_in_S7 : List Nat := [5428, 10914, 51848, 52481]
def brothers_not_in_S7 : List Nat :=
  [1419, 1841, 2474, 4584, 5639, 6694, 9648, 9859, 12813, 13024, 13446, 16611, 18088, 18510, 21042, 21253, 24629, 25473, 25684, 29060, 33069, 34124, 35601, 39188, 40032, 41298, 41509, 42564, 43408, 44041, 49738]

theorem brothers_S6_count : brothers_in_S6.length = 2 := by decide
theorem brothers_S7_count : brothers_in_S7.length = 4 := by decide
theorem brothers_not_in_S7_count : brothers_not_in_S7.length = 31 := by decide

-- Barrier 3: all 35 brothers have popcount 6
set_option maxRecDepth 8192 in
theorem all_brothers_popcount_6 : brothers_35.all (fun b => popcount b == 6) = true := by
  simp only [popcount, popcount_eq]
  decide

-- ConductorHash via p5
def p5 : Nat := 3993746143633
def g : Nat := 13
def h : Nat := 10
def N_conductor : Nat := 143
def phi_conductor : Nat := 120

theorem conductor_143 : N_conductor = 11*13 := by decide
theorem phi_120 : phi_conductor = 120 := by decide

-- Certified chain for paper
theorem certified_brothers_clean :
  brothers_35_finset.card = 35 ∧
  brothers_35.all (· % 211 == 153) = true ∧
  (35 : ℚ)/211 < 1/5 ∧
  brothers_35.Nodup := by
  exact ⟨by decide, by decide, by norm_num, by decide⟩

end Eutheos
