namespace MixedStringLiteralQualification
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

namespace Necessary
abbrev SortedRelationalEntity (Object EventFrame TimeFrame : Type) :=
  Sum String (Sum Object (Sum EventFrame TimeFrame))
def formula {Object EventFrame TimeFrame : Type} (i : Interpretation (SortedRelationalEntity Object EventFrame TimeFrame) Unit) : Nat → Prop := (fun t => ∀ v0 : Object, (fun t => ((fun t => ((fun t => i.atom "InScope" [(Sum.inr (Sum.inl v0))] t) t) ∧ ((fun t => i.atom "Classified" [(Sum.inr (Sum.inl v0))] t) t)) t) → ((fun t => i.atom "BearsLabel" [(Sum.inr (Sum.inl v0)), (Sum.inl "“Café” — \"AIR\" \\ return")] t) t)) t)

end Necessary
namespace Reversed
abbrev SortedRelationalEntity (Object EventFrame TimeFrame : Type) :=
  Sum String (Sum Object (Sum EventFrame TimeFrame))
def formula {Object EventFrame TimeFrame : Type} (i : Interpretation (SortedRelationalEntity Object EventFrame TimeFrame) Unit) : Nat → Prop := (fun t => ∀ v0 : Object, (fun t => ((fun t => i.atom "BearsLabel" [(Sum.inr (Sum.inl v0)), (Sum.inl "“Café” — \"AIR\" \\ return")] t) t) → ((fun t => ((fun t => i.atom "InScope" [(Sum.inr (Sum.inl v0))] t) t) ∧ ((fun t => i.atom "Classified" [(Sum.inr (Sum.inl v0))] t) t)) t)) t)

end Reversed
namespace DroppedScope
abbrev SortedRelationalEntity (Object EventFrame TimeFrame : Type) :=
  Sum String (Sum Object (Sum EventFrame TimeFrame))
def formula {Object EventFrame TimeFrame : Type} (i : Interpretation (SortedRelationalEntity Object EventFrame TimeFrame) Unit) : Nat → Prop := (fun t => ∀ v0 : Object, (fun t => ((fun t => i.atom "Classified" [(Sum.inr (Sum.inl v0))] t) t) → ((fun t => i.atom "BearsLabel" [(Sum.inr (Sum.inl v0)), (Sum.inl "“Café” — \"AIR\" \\ return")] t) t)) t)

end DroppedScope
namespace EscapedLabel
abbrev SortedRelationalEntity (Object EventFrame TimeFrame : Type) :=
  Sum String (Sum Object (Sum EventFrame TimeFrame))
def formula {Object EventFrame TimeFrame : Type} (i : Interpretation (SortedRelationalEntity Object EventFrame TimeFrame) Unit) : Nat → Prop := (fun t => ∀ v0 : Object, (fun t => ((fun t => ((fun t => i.atom "InScope" [(Sum.inr (Sum.inl v0))] t) t) ∧ ((fun t => i.atom "Classified" [(Sum.inr (Sum.inl v0))] t) t)) t) → ((fun t => i.atom "BearsLabel" [(Sum.inr (Sum.inl v0)), (Sum.inl "line\nline\rcarriage\ttab")] t) t)) t)

end EscapedLabel
namespace ChangedLabel
abbrev SortedRelationalEntity (Object EventFrame TimeFrame : Type) :=
  Sum String (Sum Object (Sum EventFrame TimeFrame))
def formula {Object EventFrame TimeFrame : Type} (i : Interpretation (SortedRelationalEntity Object EventFrame TimeFrame) Unit) : Nat → Prop := (fun t => ∀ v0 : Object, (fun t => ((fun t => ((fun t => i.atom "InScope" [(Sum.inr (Sum.inl v0))] t) t) ∧ ((fun t => i.atom "Classified" [(Sum.inr (Sum.inl v0))] t) t)) t) → ((fun t => i.atom "BearsLabel" [(Sum.inr (Sum.inl v0)), (Sum.inl "“Café” — \"AIR\" \\ return")] t) t)) t)

end ChangedLabel

abbrev FixtureEntity (Object EventFrame TimeFrame : Type) :=
  Sum String (Sum Object (Sum EventFrame TimeFrame))

def expected {Object EventFrame TimeFrame : Type}
    (i : Interpretation (FixtureEntity Object EventFrame TimeFrame) Unit)
    (t : Nat) (label : String) : Prop :=
  ∀ item : Object,
    (i.atom "InScope" [Sum.inr (Sum.inl item)] t ∧
      i.atom "Classified" [Sum.inr (Sum.inl item)] t) →
        i.atom "BearsLabel" [Sum.inr (Sum.inl item), Sum.inl label] t

theorem literal_label_exact {Object EventFrame TimeFrame : Type}
    (i : Interpretation (FixtureEntity Object EventFrame TimeFrame) Unit) (t : Nat) :
    Necessary.formula i t ↔ expected i t "“Café” — \"AIR\" \\ return" := Iff.rfl

theorem literal_label_escaped_exact {Object EventFrame TimeFrame : Type}
    (i : Interpretation (FixtureEntity Object EventFrame TimeFrame) Unit) (t : Nat) :
    EscapedLabel.formula i t ↔ expected i t "line\nline\rcarriage\ttab" := Iff.rfl

def fixture (scope classified available : Prop) :
    Interpretation (FixtureEntity Unit Unit Unit) Unit where
  agent := fun _ => ()
  cognitive := fun _ _ p t => p t
  constant := fun _ => Sum.inl ""
  function := fun _ _ => Sum.inl ""
  atom := fun name operands _ =>
    let label := operands.getLast?.elim "" (Sum.elim id (fun _ => ""))
    let bears := available ∧ (label == "“Café” — \"AIR\" \\ return") = true
    let choose := fun (condition : Bool) (yes no : Prop) =>
      Bool.rec (motive := fun _ => Prop) no yes condition
    choose (name == "InScope") scope
      (choose (name == "Classified") classified (choose (name == "BearsLabel") bears False))
  modal := fun _ _ _ p t => p t
  frame := fun _ _ _ => False
  frameScalar := fun _ _ => Sum.inl ""
  member := fun _ _ => False
  subclass := fun _ _ => False

theorem literal_label_converse_fails :
    Necessary.formula (fixture True False True) 0 ∧
      ¬ Reversed.formula (fixture True False True) 0 := by
  constructor
  · intro _ h
    exact False.elim h.2
  · intro h
    exact (h () ⟨True.intro, rfl⟩).2

theorem literal_label_scope_matters :
    Necessary.formula (fixture False True False) 0 ∧
      ¬ DroppedScope.formula (fixture False True False) 0 := by
  constructor
  · intro _ h
    exact False.elim h.1
  · intro h
    exact (h () True.intro).1

theorem literal_label_bytes_matter :
    Necessary.formula (fixture True True True) 0 ∧
      ¬ ChangedLabel.formula (fixture True True True) 0 := by
  constructor
  · intro _ _
    exact ⟨True.intro, rfl⟩
  · intro h
    have labelMatches := (h () ⟨True.intro, True.intro⟩).2
    change false = true at labelMatches
    cases labelMatches

#print axioms literal_label_exact
#print axioms literal_label_escaped_exact
#print axioms literal_label_converse_fails
#print axioms literal_label_scope_matters
#print axioms literal_label_bytes_matter

end MixedStringLiteralQualification
