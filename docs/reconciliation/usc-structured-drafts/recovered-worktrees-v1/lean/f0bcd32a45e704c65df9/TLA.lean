import LegalLogic.TDFOL

/- Temporal Logic of Actions. The observation function specifies exactly which
   variables must stutter. ENABLED quantifies over successor states, independent
   of which successor the current behavior takes. -/
namespace LegalLogic.TLA

abbrev Behavior (State : Type) := Nat → State
abbrev Action (State : Type) := State → State → Prop

variable {S V : Type}

def unchanged (view : S → V) : Action S := fun s s' => view s' = view s
def square (a : Action S) (view : S → V) : Action S := fun s s' => a s s' ∨ unchanged view s s'
def angle (a : Action S) (view : S → V) : Action S := fun s s' => a s s' ∧ ¬ unchanged view s s'
def enabled (a : Action S) (s : S) := ∃ s', a s s'
def state (p : S → Prop) : Claim (Behavior S) := fun b t => p (b t)
def step (a : Action S) : Claim (Behavior S) := fun b t => a (b t) (b (t+1))

def spec (init : S → Prop) (a : Action S) (view : S → V) (b : Behavior S) :=
  init (b 0) ∧ Temporal.always (step (square a view)) b 0

def leadsTo (p q : Claim (Behavior S)) : Claim (Behavior S) :=
  Temporal.always (fun b t => p b t → Temporal.eventually q b t)

/-- Continuous enablement from some point requires infinitely many genuine steps. -/
def weakFair (a : Action S) (view : S → V) (b : Behavior S) :=
  Temporal.eventually (Temporal.always (state (enabled (angle a view)))) b 0 →
    Temporal.always (Temporal.eventually (step (angle a view))) b 0

/-- Enablement infinitely often is enough to trigger strong fairness. -/
def strongFair (a : Action S) (view : S → V) (b : Behavior S) :=
  Temporal.always (Temporal.eventually (state (enabled (angle a view)))) b 0 →
    Temporal.always (Temporal.eventually (step (angle a view))) b 0

theorem strong_to_weak (a : Action S) (view : S → V) (b : Behavior S)
    (hf : strongFair a view b) : weakFair a view b := by
  rintro ⟨j, _, always⟩
  apply hf
  intro t _
  cases Nat.lt_or_ge t j with
  | inl lt => exact ⟨j, Nat.le_of_lt lt, always j (Nat.le_refl j)⟩
  | inr ge => exact ⟨t, Nat.le_refl t, always t ge⟩

theorem invariant (init inv : S → Prop) (a : Action S) (view : S → V) (b : Behavior S)
    (base : ∀ s, init s → inv s)
    (preserve : ∀ s s', inv s → a s s' → inv s')
    (stable : ∀ s s', inv s → unchanged view s s' → inv s')
    (run : spec init a view b) : Temporal.always (state inv) b 0 := by
  intro t bound
  clear bound
  change inv (b t)
  induction t with
  | zero => exact base _ run.1
  | succ t ih =>
    cases run.2 t (Nat.zero_le t) with
    | inl act => exact preserve _ _ ih act
    | inr same => exact stable _ _ ih same

theorem infinite_idle_unfair :
    let a : Action Nat := fun x y => y = x+1
    let b : Behavior Nat := fun _ => 0
    spec (· = 0) a id b ∧ ¬ weakFair a id b := by
  intro a b
  refine ⟨⟨rfl, fun _ _ => Or.inr rfl⟩, ?_⟩
  intro wf
  have en : ∀ n, enabled (angle a id) (b n) :=
    fun _ => ⟨1, rfl, (by decide : ¬ (1 = 0))⟩
  obtain ⟨_, _, _, diff⟩ := wf ⟨0, Nat.le_refl _, fun t _ => en t⟩ 0 (Nat.le_refl _)
  exact diff rfl

theorem projected_stutter :
    square (fun (_ _ : Bool × Bool) => False) Prod.fst (true, false) (true, true) ∧
    ¬ square (fun (_ _ : Bool × Bool) => False) id (true, false) (true, true) := by
  refine ⟨Or.inr rfl, ?_⟩
  rintro (bad | same)
  · exact bad
  · exact (by decide : true ≠ false) (congrArg Prod.snd same)

end LegalLogic.TLA
