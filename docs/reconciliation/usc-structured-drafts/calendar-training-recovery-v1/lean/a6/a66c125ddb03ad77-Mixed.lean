namespace MixedRelationalQualification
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

namespace Alternative0
abbrev SortedRelationalEntity (Object EventFrame TimeFrame : Type) :=
  Sum Unit (Sum Object (Sum EventFrame TimeFrame))
def formula {Object EventFrame TimeFrame : Type} (i : Interpretation (SortedRelationalEntity Object EventFrame TimeFrame) Unit) : Nat → Prop := (fun t => ∀ v0 : EventFrame, (fun t => ∀ v1 : TimeFrame, (fun t => ∀ v2 : Object, (fun t => ∀ v3 : Object, (fun t => ∀ v4 : Object, (fun t => ∀ v5 : Object, (fun t => ((fun t => ((fun t => ((fun t => ((fun t => i.atom "President" [(Sum.inr (Sum.inl v2))] t) t) ∧ ((fun t => i.atom "CorpsEngineers" [(Sum.inr (Sum.inl v4))] t) t)) t) ∧ ((fun t => i.atom "DistrictColumbia" [(Sum.inr (Sum.inl v5))] t) t)) t) ∧ ((fun t => i.atom "MayorOf" [(Sum.inr (Sum.inl v3)), (Sum.inr (Sum.inl v5))] t) t)) t) → ((i.modal "deontic:P" [] none (fun t => ((fun t => ∀ v6 : Object, (fun t => ∀ v7 : Object, (fun t => ∀ v8 : Object, (fun t => ∀ v9 : Object, (fun t => ((fun t => ((fun t => ((fun t => ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v6)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t) ∧ ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v7)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t) ∧ ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v8)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t) ∧ ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v9)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t) → ((fun t => ((fun t => ((fun t => ((fun t => ((fun t => ((fun t => v6 = v7) t) ∨ ((fun t => v6 = v8) t)) t) ∨ ((fun t => v6 = v9) t)) t) ∨ ((fun t => v7 = v8) t)) t) ∨ ((fun t => v7 = v9) t)) t) ∨ ((fun t => v8 = v9) t)) t)) t) t) t) t) t) ∧ ((fun t => ∃ v10 : Object, (fun t => ((fun t => i.atom "DutiesOf" [(Sum.inr (Sum.inl v10)), (Sum.inr (Sum.inl v3))] t) t) ∧ ((fun t => ∀ v11 : Object, (fun t => ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v11)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t) → ((fun t => ((fun t => ((fun t => ((fun t => i.atom "Officer" [(Sum.inr (Sum.inl v11))] t) t) ∧ ((fun t => i.atom "AssignedTo" [(Sum.inr (Sum.inl v11)), (Sum.inr (Sum.inl v4))] t) t)) t) ∧ ((fun t => i.atom "Detail" [(Sum.inr (Sum.inl v2)), (Sum.inr (Sum.inl v11)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t) ∧ ((fun t => i.atom "PurposeAssistInDischarging" [(Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inl v11)), (Sum.inr (Sum.inl v3)), (Sum.inr (Sum.inl v10)), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t)) t) t)) t) t))) t)) t) t) t) t) t) t)

end Alternative0
namespace Alternative1
abbrev SortedRelationalEntity (Object EventFrame TimeFrame : Type) :=
  Sum Unit (Sum Object (Sum EventFrame TimeFrame))
def formula {Object EventFrame TimeFrame : Type} (i : Interpretation (SortedRelationalEntity Object EventFrame TimeFrame) Unit) : Nat → Prop := (fun t => ∀ v0 : EventFrame, (fun t => ∀ v1 : TimeFrame, (fun t => ∀ v2 : Object, (fun t => ∀ v3 : Object, (fun t => ∀ v4 : Object, (fun t => ∀ v5 : Object, (fun t => ((fun t => ((fun t => ((fun t => ((fun t => ((fun t => i.atom "President" [(Sum.inr (Sum.inl v2))] t) t) ∧ ((fun t => i.atom "CorpsEngineers" [(Sum.inr (Sum.inl v4))] t) t)) t) ∧ ((fun t => i.atom "DistrictColumbia" [(Sum.inr (Sum.inl v5))] t) t)) t) ∧ ((fun t => i.atom "MayorOf" [(Sum.inr (Sum.inl v3)), (Sum.inr (Sum.inl v5))] t) t)) t) ∧ ((fun t => ∀ v6 : Object, (fun t => ∀ v7 : Object, (fun t => ∀ v8 : Object, (fun t => ∀ v9 : Object, (fun t => ((fun t => ((fun t => ((fun t => ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v6)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t) ∧ ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v7)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t) ∧ ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v8)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t) ∧ ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v9)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t) → ((fun t => ((fun t => ((fun t => ((fun t => ((fun t => ((fun t => v6 = v7) t) ∨ ((fun t => v6 = v8) t)) t) ∨ ((fun t => v6 = v9) t)) t) ∨ ((fun t => v7 = v8) t)) t) ∨ ((fun t => v7 = v9) t)) t) ∨ ((fun t => v8 = v9) t)) t)) t) t) t) t) t)) t) → ((i.modal "deontic:P" [] none (fun t => ∃ v10 : Object, (fun t => ((fun t => i.atom "DutiesOf" [(Sum.inr (Sum.inl v10)), (Sum.inr (Sum.inl v3))] t) t) ∧ ((fun t => ∀ v11 : Object, (fun t => ((fun t => i.atom "Member" [(Sum.inr (Sum.inl v11)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t) → ((fun t => ((fun t => ((fun t => ((fun t => i.atom "Officer" [(Sum.inr (Sum.inl v11))] t) t) ∧ ((fun t => i.atom "AssignedTo" [(Sum.inr (Sum.inl v11)), (Sum.inr (Sum.inl v4))] t) t)) t) ∧ ((fun t => i.atom "Detail" [(Sum.inr (Sum.inl v2)), (Sum.inr (Sum.inl v11)), (Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t) ∧ ((fun t => i.atom "PurposeAssistInDischarging" [(Sum.inr (Sum.inr (Sum.inl v0))), (Sum.inr (Sum.inl v11)), (Sum.inr (Sum.inl v3)), (Sum.inr (Sum.inl v10)), (Sum.inr (Sum.inr (Sum.inr v1)))] t) t)) t)) t) t)) t)) t)) t) t) t) t) t) t)

end Alternative1
namespace Identity
abbrev SortedRelationalEntity (Object EventFrame TimeFrame : Type) :=
  Sum Unit (Sum Object (Sum EventFrame TimeFrame))
def formula {Object EventFrame TimeFrame : Type} (i : Interpretation (SortedRelationalEntity Object EventFrame TimeFrame) Unit) : Nat → Prop := (fun t => ∀ v0 : Object, (fun t => v0 = v0) t)


def emptyInterpretation : Interpretation (SortedRelationalEntity Empty Empty Empty) Unit where
  agent := fun _ => ()
  cognitive := fun _ _ _ _ => False
  constant := fun _ => Sum.inl ()
  function := fun _ _ => Sum.inl ()
  atom := fun _ _ _ => False
  modal := fun _ _ _ _ _ => False
  frame := fun _ _ _ => False
  frameScalar := fun _ _ => Sum.inl ()
  member := fun _ _ => False
  subclass := fun _ _ => False

example : formula emptyInterpretation 0 := by
  intro x
  exact Empty.elim x

example {Object EventFrame TimeFrame : Type}
    (i : Interpretation (SortedRelationalEntity Object EventFrame TimeFrame) Unit)
    (t : Nat) : formula i t := by
  intro x
  rfl

end Identity
end MixedRelationalQualification
