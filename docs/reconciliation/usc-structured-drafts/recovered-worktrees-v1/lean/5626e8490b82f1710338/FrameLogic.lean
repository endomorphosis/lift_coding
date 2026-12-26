/- Positive F-logic with multiple inheritance, partial scalar methods, set-valued
   methods and range signatures. An absent slot does not entail a negated value. -/
namespace LegalLogic.FrameLogic

structure Structure (Obj Class Key : Type) where
  direct : Obj → Class → Prop
  parent : Class → Class → Prop
  scalar : Obj → Key → Option Obj
  values : Obj → Key → Obj → Prop
  signature : Class → Key → Class → Prop

variable {O C K : Type} (m : Structure O C K)

/-- Finite derivations give the reflexive transitive closure even with cycles. -/
inductive Subclass : C → C → Prop where
  | same (c) : Subclass c c
  | up {a b c} : m.parent a b → Subclass b c → Subclass a c

def member (x : O) (c : C) : Prop := ∃ b, m.direct x b ∧ Subclass m b c

inductive Kind where
  | single | many

def slot (k : Kind) (x : O) (key : K) (y : O) : Prop :=
  match k with
  | .single => m.scalar x key = some y
  | .many => m.values x key y

def WellTyped : Prop :=
  ∀ x c key range y k, member m x c → m.signature c key range →
    slot m k x key y → member m y range

theorem transitive {a b c : C} (ab : Subclass m a b) (bc : Subclass m b c) :
    Subclass m a c := by
  induction ab with
  | same => exact bc
  | up edge _ ih => exact .up edge (ih bc)

theorem inheritance {x : O} {a b : C} (h : member m x a) (g : Subclass m a b) :
    member m x b := by
  obtain ⟨root, direct, path⟩ := h
  exact ⟨root, direct, transitive m path g⟩

theorem inherited_range (typed : WellTyped m) {a c r : C} {key : K} {x y : O} {k : Kind}
    (instanceOf : member m x a) (up : Subclass m a c) (sig : m.signature c key r)
    (value : slot m k x key y) : member m y r :=
  typed x c key r y k (inheritance m instanceOf up) sig value

theorem single_valued {x y z : O} {key : K}
    (left : slot m .single x key y) (right : slot m .single x key z) : y = z :=
  Option.some.inj (Eq.trans (Eq.symm left) right)

theorem many_is_not_single :
    ∃ m : Structure Bool Unit Unit,
      slot m .many false () true ∧ slot m .many false () false ∧
      ¬ slot m .single false () true := by
  let m : Structure Bool Unit Unit :=
    ⟨fun _ _ => False, fun _ _ => False, fun _ _ => none, fun _ _ _ => True, fun _ _ _ => False⟩
  exact ⟨m, True.intro, True.intro, fun e => nomatch (show none = some true from e)⟩

end LegalLogic.FrameLogic
