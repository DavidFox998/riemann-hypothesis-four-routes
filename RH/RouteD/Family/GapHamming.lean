/- Sync-lock: inlined from eutheos-property/Family/GapHamming.lean
   Canonical source: DavidFox998/eutheos-property. Mirror changes upstream.
-/
import RH.RouteD.Family.Brothers1419

namespace Eutheos

/-!
  Family.GapHamming
  Minimum residue gap and Hamming separation for brothers_35.

  Note on mod 193: brothers_35 has 35 elements but only 34 distinct residues mod 193.
  Elements 1841 and 42564 both map to 104 mod 193, so min_gap mod 193 = 0.
  The injectivity / gap result holds at the *product* modulus 191×193 = 36863.
  See TwinPrimes.lean: mod_193_distinct, mod_191_193_product_Nodup.
-/

-- Gap between distinct residues (sorted difference minimum)
def min_gap (L : List Nat) : Nat :=
  let S := L.mergeSort (· ≤ ·)
  match S with
  | [] => 0
  | _ :: rest =>
    (S.zip rest).map (fun (a, b) => b - a) |>.foldl Nat.min 1000000

/-- Kernel-reducible surrogate for `min_gap`: same adjacent-difference fold,
    but the sort is `List.insertionSort` (structural recursion) instead of
    `List.mergeSort` (well-founded recursion — the kernel cannot reduce it,
    so plain `decide` fails on `min_gap` statements). -/
def min_gapF (L : List Nat) : Nat :=
  let S := L.insertionSort (· ≤ ·)
  match S with
  | [] => 0
  | _ :: rest =>
    (S.zip rest).map (fun (a, b) => b - a) |>.foldl Nat.min 1000000

/-- Bridge: the two sorts agree (`List.mergeSort_eq_insertionSort`), so the
    two gap functions are equal. -/
theorem min_gap_eq (L : List Nat) : min_gap L = min_gapF L := by
  unfold min_gap min_gapF
  rw [List.mergeSort_eq_insertionSort]

def min_gap_191   : Nat := min_gap (brothers_35.map (· % 191))
def min_gap_36863 : Nat := min_gap (brothers_35.map (· % (191 * 193)))

-- Positive gap ⇔ all residues distinct

set_option maxRecDepth 8192 in
/-- **gap_191_pos** (PROVED): 35 brothers have 35 distinct residues mod 191. -/
theorem gap_191_pos   : 0 < min_gap_191   := by
  show 0 < min_gap (brothers_35.map (· % 191))
  rw [min_gap_eq]
  decide

set_option maxRecDepth 8192 in
/-- **gap_36863_pos** (PROVED): 35 brothers have 35 distinct residues mod 36863. -/
theorem gap_36863_pos : 0 < min_gap_36863 := by
  show 0 < min_gap (brothers_35.map (· % (191 * 193)))
  rw [min_gap_eq]
  decide

set_option maxRecDepth 8192 in
/-- **gap_193_collision** (PROVED): min gap mod 193 is 0 — 1841 and 42564 share residue 104. -/
theorem gap_193_collision : min_gap (brothers_35.map (· % 193)) = 0 := by
  rw [min_gap_eq]
  decide

-- Hamming separation: number of bits that differ between two brothers
def hamming (a b : Nat) : Nat := (Nat.bits (a ^^^ b)).count true

/-- Kernel-reducible hamming distance, via `popcountF` (see Brothers1419). -/
def hammingF (a b : Nat) : Nat := popcountF (a ^^^ b).succ (a ^^^ b)

theorem hamming_eq (a b : Nat) : hamming a b = hammingF a b := by
  show (Nat.bits (a ^^^ b)).count true = popcountF (a ^^^ b).succ (a ^^^ b)
  exact bits_count_eq_popcountF _ _ (Nat.lt_succ_self (a ^^^ b))

def min_hamming : Nat :=
  let pairs := brothers_35.flatMap (fun a =>
    brothers_35.map (fun b => if a < b then hamming a b else 100))
  pairs.foldl Nat.min 100

/-- Kernel-reducible surrogate for `min_hamming`. The fold itself is not
    evaluated by `decide` (a 1225-step fold exceeds kernel-checkable
    recursion depth); `hamming_ge_2` below instead bounds the fold by its
    elements via `foldl_min_ge` and the finite check `pair_check`. -/
def min_hammingF : Nat :=
  let pairs := brothers_35.flatMap (fun a =>
    brothers_35.map (fun b => if a < b then hammingF a b else 100))
  pairs.foldl Nat.min 100

theorem min_hamming_eq : min_hamming = min_hammingF := by
  simp only [min_hamming, min_hammingF, hamming_eq]

set_option maxRecDepth 8192 in
/-- Finite check: every pair of distinct brothers has hamming distance ≥ 2.
    Stated with `∈` so its decidability instance is `List.decidableBAll`,
    whose evaluation the kernel can check. -/
theorem pair_check : ∀ a ∈ brothers_35, ∀ b ∈ brothers_35, a < b → 2 ≤ hammingF a b := by
  decide

/-- A `Nat.min` fold is bounded below by any bound shared by its seed and
    every element of the list. -/
theorem foldl_min_ge {l : List Nat} {c k : Nat} (hk : c ≤ k) (h : ∀ x ∈ l, c ≤ x) :
    c ≤ l.foldl Nat.min k := by
  induction l generalizing k with
  | nil => exact hk
  | cons x xs ih =>
    simp only [List.foldl_cons]
    apply ih
    · exact Nat.le_min.mpr ⟨hk, h x (by simp)⟩
    · intro y hy; exact h y (List.mem_cons_of_mem x hy)

/-- **hamming_ge_2** (PROVED): every pair of distinct brothers differs in ≥ 2 bit positions. -/
theorem hamming_ge_2 : 2 ≤ min_hamming := by
  rw [min_hamming_eq]
  unfold min_hammingF
  apply foldl_min_ge (by norm_num : (2 : Nat) ≤ 100)
  intro x hx
  simp only [List.mem_flatMap, List.mem_map] at hx
  obtain ⟨a, ha, b, hb, hx⟩ := hx
  subst hx
  by_cases hab : a < b
  · rw [if_pos hab]; exact pair_check a ha b hb hab
  · rw [if_neg hab]; norm_num

end Eutheos
