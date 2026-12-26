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

namespace Case0
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ∀ v0 : Entity, (fun t => ((fun t => i.atom "Person" [v0] t) t) → ((fun t => i.atom "Eligible" [v0] t) t)) t)
end Case0
namespace Case1
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] none (fun t => i.atom "retain" [(i.constant "entity:agency"), (i.constant "entity:record")] t))
end Case1
namespace Case2
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] none (fun t => i.atom "retain" [(i.constant "entity:agency"), (i.constant "entity:record")] t))
end Case2
namespace Case3
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] none (fun t => i.atom "retain" [(i.constant "entity:agency"), (i.constant "entity:record")] t))
end Case3
namespace Case4
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (alwaysTime (fun t => i.atom "retain" [(i.constant "entity:agency"), (i.constant "entity:record")] t))
end Case4
namespace Case5
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (untilTime (fun t => i.atom "retain" [(i.constant "entity:agency")] t) (fun t => i.atom "released" [(i.constant "entity:record")] t))
end Case5
namespace Case6
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (alwaysTime (i.modal "deontic:O" [] none (fun t => i.atom "retain" [(i.constant "entity:agency"), (i.constant "entity:record")] t)))
end Case6
namespace Case7
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] none (fun t => i.atom "retain" [(i.function "Agency" []), (i.function "Record" [])] t))
end Case7
namespace Case8
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] none (fun t => i.atom "retain" [(i.function "Agency" []), (i.function "Record" [])] t))
end Case8
namespace Case9
def formula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] none (fun t => i.atom "retain" [(i.function "Agency" []), (i.function "Record" [])] t))
end Case9
namespace SortedTime
abbrev NativeSortedTDFOLEntity (Object Agent Event Time : Type) :=
  Sum Unit (Sum Object (Sum Agent (Sum Event Time)))

def formula_0 {Object Agent Event Time : Type} (i : Interpretation (NativeSortedTDFOLEntity Object Agent Event Time) Unit) : Nat → Prop := (fun t => ∀ v0 : Agent, (fun t => ∀ v1 : Time, (fun t => ((fun t => i.atom "Approved" [(Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr (Sum.inr v1))))] t) t) → ((i.modal "deontic:O" [] none (fun t => i.atom "File" [(Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr (Sum.inr v1))))] t)) t)) t) t)

end SortedTime
namespace SortedEvent
abbrev NativeSortedTDFOLEntity (Object Agent Event Time : Type) :=
  Sum Unit (Sum Object (Sum Agent (Sum Event Time)))

def formula_0 {Object Agent Event Time : Type} (i : Interpretation (NativeSortedTDFOLEntity Object Agent Event Time) Unit) : Nat → Prop := (fun t => ∀ v0 : Agent, (fun t => ∃ v1 : Event, (fun t => ((fun t => i.atom "Approved" [(Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr (Sum.inl v1))))] t) t) → ((i.modal "deontic:P" [] none (fun t => i.atom "File" [(Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr (Sum.inl v1))))] t)) t)) t) t)

end SortedEvent

def permitOnly : Interpretation Unit Unit where
  agent := fun _ => ()
  cognitive := fun _ _ body => body
  constant := fun _ => ()
  function := fun _ _ => ()
  atom := fun _ _ _ => True
  modal := fun label _ _ body t => label = "deontic:P" ∧ body t
  frame := fun _ _ _ => False
  frameScalar := fun _ _ => ()
  member := fun _ _ => False
  subclass := fun _ _ => False
theorem permissionHolds : Case2.formula_0 permitOnly 0 := by exact ⟨rfl, trivial⟩
theorem obligationFails : ¬ Case1.formula_0 permitOnly 0 := by
  intro h
  exact (by decide : ¬ (("deontic:O" : String) = "deontic:P")) h.1

theorem emptyTime (i : Interpretation (SortedTime.NativeSortedTDFOLEntity Unit Unit Unit Empty) Unit) :
    SortedTime.formula_0 i 0 := fun _ due => nomatch due
theorem emptyEvent (i : Interpretation (SortedEvent.NativeSortedTDFOLEntity Unit Unit Empty Unit) Unit) :
    ¬ SortedEvent.formula_0 i 0 := by
  intro holds
  obtain ⟨event, _⟩ := holds ()
  exact nomatch event

#print axioms permissionHolds
#print axioms obligationFails
#print axioms emptyTime
#print axioms emptyEvent
