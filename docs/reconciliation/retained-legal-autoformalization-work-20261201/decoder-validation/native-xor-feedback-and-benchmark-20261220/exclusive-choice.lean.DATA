set_option autoImplicit false
structure Interpretation (Entity Agent : Type) where
  agent : String → Agent
  cognitive : String → Agent → (Nat → Prop) → Nat → Prop
  constant : String → Entity
  function : String → List Entity → Entity
  atom : String → List Entity → Nat → Prop
  modal : String → List Entity → Option String → (Nat → Prop) → Nat → Prop
  frame : Entity → String → Entity → Prop
  frameScalar : Entity → String → Entity
  member : Entity → Entity → Prop
  subclass : Entity → Entity → Prop

def nextTime (p : Nat → Prop) (t : Nat) : Prop := p (t + 1)
def alwaysTime (p : Nat → Prop) (t : Nat) : Prop := ∀ u, t ≤ u → p u
def eventuallyTime (p : Nat → Prop) (t : Nat) : Prop := ∃ u, t ≤ u ∧ p u
def untilTime (p q : Nat → Prop) (t : Nat) : Prop :=
  ∃ u, t ≤ u ∧ q u ∧ ∀ v, t ≤ v → v < u → p v
def sinceTime (p q : Nat → Prop) (t : Nat) : Prop :=
  ∃ u, u ≤ t ∧ q u ∧ ∀ v, u < v → v ≤ t → p v
def weakUntilTime (p q : Nat → Prop) (t : Nat) : Prop := untilTime p q t ∨ alwaysTime p t
def releaseTime (p q : Nat → Prop) (t : Nat) : Prop := ¬ untilTime (fun u => ¬ p u) (fun u => ¬ q u) t

namespace ExclusiveNotice
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((fun t => i.atom "Ready" [] t) t) → ((i.modal "deontic:O" [] none (fun t => (fun p q : Prop => (p ∧ ¬ q) ∨ (¬ p ∧ q)) ((fun t => i.atom "NoticeFiled" [] t) t) ((fun t => i.atom "HearingHeld" [] t) t))) t))
end ExclusiveNotice
namespace InclusiveNotice
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((fun t => i.atom "Ready" [] t) t) → ((i.modal "deontic:O" [] none (fun t => ((fun t => i.atom "NoticeFiled" [] t) t) ∨ ((fun t => i.atom "HearingHeld" [] t) t))) t))
end InclusiveNotice

def noticeAt (hasHearing : Bool) : Interpretation Unit Unit where
  agent := fun _ => ()
  cognitive := fun _ _ body => body
  constant := fun _ => ()
  function := fun _ _ => ()
  atom := fun name _ t =>
    if name = "Ready" then t = 0 else
    if name = "NoticeFiled" then t = 1 else
    if name = "HearingHeld" then hasHearing = true ∧ t = 1 else False
  modal := fun label _ _ body t => label = "deontic:O" ∧ body (t + 1)
  frame := fun _ _ _ => False
  frameScalar := fun _ _ => ()
  member := fun _ _ => False
  subclass := fun _ _ => False

theorem xorExactlyOne : ExclusiveNotice.formula_0 (noticeAt false) 0 := by
  intro _
  refine ⟨rfl, Or.inl ⟨rfl, ?_⟩⟩
  intro hearing
  cases hearing.1

theorem xorBothRefuses : ¬ ExclusiveNotice.formula_0 (noticeAt true) 0 := by
  intro h
  rcases (h rfl).2 with ⟨_, noHearing⟩ | ⟨noNotice, _⟩
  · exact noHearing ⟨rfl, rfl⟩
  · exact noNotice rfl

theorem orBothAdmits : InclusiveNotice.formula_0 (noticeAt true) 0 := by
  intro _
  exact ⟨rfl, Or.inl rfl⟩

theorem xorOutsideTrigger : ExclusiveNotice.formula_0 (noticeAt true) 1 := by
  intro ready
  cases ready

#print axioms xorExactlyOne
#print axioms xorBothRefuses
#print axioms orBothAdmits
#print axioms xorOutsideTrigger
