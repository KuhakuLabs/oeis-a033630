import Std

/-!
Layer sums are lists, with one entry per choice, including repeated sums.
We assume bounds on the residue counts and prove the resulting bound for totals.
-/
namespace DivisorPartitions

/-- Combine a sum x from the first layer with a sum y from the remaining layers,
    whose weights have already been divided by p. -/
def combine (p : Nat) (left right : List Nat) : List Nat :=
  left.flatMap fun x => right.map fun y => x + p * y

def hits (sums : List Nat) (target : Nat) : Nat :=
  sums.countP fun x => x == target

def residues (sums : List Nat) (p target : Nat) : Nat :=
  sums.countP fun x => x % p == target % p

/-- Fixing x leaves at most one possible value of the remaining sum. -/
private theorem fixed_left {p bound : Nat} (hp : 0 < p) (x target : Nat)
    (right : List Nat) (hr : ∀ t, hits right t ≤ bound) :
    hits (right.map fun y => x + p * y) target ≤
      if x % p == target % p then bound else 0 := by
  unfold hits
  rw [List.countP_map]
  by_cases h : ∃ y, x + p * y = target
  · obtain ⟨y, rfl⟩ := h
    simp only [Nat.add_mul_mod_self_left, BEq.rfl, ite_true]
    have same : ((fun z => z == x + p * y) ∘ (fun t => x + p * t)) =
        (fun t => t == y) := by
      funext t
      apply Bool.eq_iff_iff.mpr
      simp only [Function.comp_apply, beq_iff_eq, Nat.add_left_cancel_iff]
      exact ⟨Nat.mul_left_cancel hp, congrArg (p * ·)⟩
    rw [same]
    exact hr y
  · have zero : right.countP ((fun z => z == target) ∘ (fun t => x + p * t)) = 0 := by
      apply List.countP_eq_zero.mpr
      intro t _ ht
      exact h ⟨t, beq_iff_eq.mp ht⟩
    rw [zero]
    exact Nat.zero_le _

/-- The bound on the remaining layers must hold uniformly in their target. -/
theorem combine_bound {p bound : Nat} (hp : 0 < p) (left right : List Nat)
    (hr : ∀ t, hits right t ≤ bound) (target : Nat) :
    hits (combine p left right) target ≤ residues left p target * bound := by
  induction left with
  | nil => simp [hits, combine, residues]
  | cons x xs ih =>
    have hx := fixed_left hp x target right hr
    unfold hits combine residues at *
    rw [List.flatMap_cons, List.countP_append, List.countP_cons, Nat.add_mul]
    cases h : (x % p == target % p) <;> rw [h] at hx <;>
      simp only [Bool.false_eq_true, ite_false, ite_true, Nat.one_mul, Nat.zero_mul] at hx ⊢ <;>
      omega

/-- The bound applies to every residue class, counting repetitions. -/
structure Layer where
  modulus : Nat
  sums : List Nat
  bound : Nat
  positive : 0 < modulus
  valid : ∀ t, residues sums modulus t ≤ bound

def allSums : List Layer → List Nat
  | [] => [0]
  | layer :: rest => combine layer.modulus layer.sums (allSums rest)

theorem product_bound (layers : List Layer) (target : Nat) :
    hits (allSums layers) target ≤ (layers.map Layer.bound).prod := by
  induction layers generalizing target with
  | nil => exact List.countP_le_length
  | cons layer rest ih =>
    exact Nat.le_trans (combine_bound layer.positive _ _ ih target)
      (Nat.mul_le_mul_right _ (layer.valid target))

/-- Choosing at most one representative per residue in each layer yields distinct totals. -/
theorem unique_total (layers : List Layer) (target : Nat)
    (distinct : ∀ layer ∈ layers, layer.bound = 1) :
    hits (allSums layers) target ≤ 1 := by
  apply Nat.le_trans (product_bound layers target)
  suffices (layers.map Layer.bound).prod = 1 from Nat.le_of_eq this
  induction layers with
  | nil => rfl
  | cons layer rest ih =>
    rw [List.map_cons, List.prod_cons, distinct layer List.mem_cons_self, Nat.one_mul]
    exact ih fun l h => distinct l (List.mem_cons_of_mem _ h)

/-- Count choices with multiplicity, even when their totals agree. -/
theorem number_of_choices (layers : List Layer) :
    (allSums layers).length = (layers.map fun l => l.sums.length).prod := by
  have step (p : Nat) (left right : List Nat) :
      (combine p left right).length = left.length * right.length := by
    induction left with
    | nil => simp [combine]
    | cons x xs ih =>
      unfold combine at *
      rw [List.flatMap_cons, List.length_append, List.length_map, ih,
        List.length_cons, Nat.add_mul, Nat.one_mul, Nat.add_comm]
  induction layers with
  | nil => rfl
  | cons layer rest ih =>
    rw [allSums, step, ih, List.map_cons, List.prod_cons]

end DivisorPartitions
