import IPFSLogic.FirstOrderEvents

/- Source vocabulary, before standard translation to first-order relations.
   A temporal sort alone does not imply a temporal operator. An agent-relative
   norm belongs to DCEC even if its scope is propositional. -/
set_option autoImplicit false
namespace IPFSLogic.Fragments
open TDFOL (Signature Kind Unary Binary)
open DCEC (Expression)
variable {L : Signature} {Γ : List Kind}

inductive Family where
  | fol | dfol | tfol | tdfol | cec | dcec
  deriving Repr, DecidableEq

structure Use where
  deontic : Bool := false
  temporal : Bool := false
  eventLanguage : Bool := false
  higher : Bool := false
  deriving Repr, DecidableEq

def union (l r : Use) : Use :=
  ⟨l.deontic || r.deontic, l.temporal || r.temporal,
    l.eventLanguage || r.eventLanguage, l.higher || r.higher⟩

def one : Unary → Use
  | .negate => {}
  | .obligatory | .permissible | .forbidden => {deontic := true}
  | .always | .eventually | .next => {temporal := true}

def two : Binary → Use
  | .both | .either | .implies | .iff | .xor => {}
  | .until | .since | .weakUntil | .release => {temporal := true}

def needs : {Γ : List Kind} → Expression L Γ → Use
  | _, .atom .. | _, .equal .. => {}
  | _, .unary op p => union (one op) (needs p)
  | _, .binary op p q => union (two op) (union (needs p) (needs q))
  | _, .all _ p => needs p
  | _, .some _ p => needs p
  | _, .norm _ _ p => union {deontic := true, eventLanguage := true} (needs p)
  | _, .position _ _ p =>
    union {deontic := true, eventLanguage := true, higher := true} (needs p)
  | _, .cognitive _ _ p => union {eventLanguage := true} (needs p)
  | _, .atTime _ p => union {temporal := true, eventLanguage := true} (needs p)
  | _, .happens .. | _, .holdsAt .. | _, .initiates .. | _, .terminates .. =>
    {eventLanguage := true}

def fits (u : Use) : Family → Bool
  | .fol => !(u.deontic || u.temporal || u.eventLanguage || u.higher)
  | .dfol => !(u.temporal || u.eventLanguage || u.higher)
  | .tfol => !(u.deontic || u.eventLanguage || u.higher)
  | .tdfol => !(u.eventLanguage || u.higher)
  | .cec => !(u.deontic || u.higher)
  | .dcec => true

def accepts (f : Family) (p : Expression L Γ) : Bool := fits (needs p) f

structure InFamily (f : Family) (L : Signature) (Γ : List Kind) where
  term : Expression L Γ
  checked : accepts f term = true

def restrictTo (f : Family) (p : Expression L Γ) : Option (InFamily f L Γ) :=
  if ok : accepts f p = true then some ⟨p,ok⟩ else none

theorem exact_check (f : Family) (p : Expression L Γ) :
    (restrictTo f p).map InFamily.term = if accepts f p then some p else none := by
  unfold restrictTo
  split <;> rfl

theorem intersection (p : Expression L Γ) :
    (accepts .dfol p && accepts .tfol p) = accepts .fol p := by
  unfold accepts
  obtain ⟨d,t,e,h⟩ := needs p
  cases d <;> cases t <;> cases e <;> cases h <;> rfl

theorem branches (p : Expression L Γ)
    (ok : accepts .dfol p || accepts .tfol p) : accepts .tdfol p = true := by
  unfold accepts at *
  cases eq : needs p with
  | mk d t e h =>
    rw [eq] at ok
    cases d <;> cases t <;> cases e <;> cases h <;> first | rfl | contradiction

theorem no_position (p : Expression L Γ) :
    (FirstOrder.fromDCEC p).isSome = !(needs p).higher := by
  induction p with
  | atom | equal | happens | holdsAt | initiates | terminates | position => rfl
  | all k p ih | some k p ih | cognitive _ _ p ih | norm _ _ p ih | atTime _ p ih =>
    rw [needs,FirstOrder.fromDCEC]
    cases hp : FirstOrder.fromDCEC p <;> rw [hp] at ih <;> exact ih
  | unary op p ih =>
    rw [needs,FirstOrder.fromDCEC]
    cases op <;> cases hp : FirstOrder.fromDCEC p <;> rw [hp] at ih <;> exact ih
  | binary op p q ih jh =>
    rw [needs,FirstOrder.fromDCEC]
    have c : (two op).higher = false := by cases op <;> rfl
    change _ = !( (two op).higher || ((needs p).higher || (needs q).higher) )
    rw [c]
    cases hp : FirstOrder.fromDCEC p <;> cases hq : FirstOrder.fromDCEC q <;>
      rw [hp] at ih <;> rw [hq] at jh <;>
      cases h : (needs p).higher <;> cases k : (needs q).higher <;>
      rw [h] at ih <;> rw [k] at jh <;> first | rfl | contradiction

theorem cec_translates (p : InFamily .cec L Γ) :
    (FirstOrder.fromDCEC p.term).isSome = true := by
  rw [no_position]
  have h := p.checked
  unfold accepts at h
  cases e : needs p.term with
  | mk d t c a =>
    rw [e] at h
    cases d <;> cases a <;> first | rfl | contradiction

def modal : {Γ : List Kind} → TDFOL.Formula L Γ → Use
  | _, .atom .. | _, .equal .. => {}
  | _, .unary op p => union (one op) (modal p)
  | _, .binary op p q => union (two op) (union (modal p) (modal q))
  | _, .all _ p => modal p
  | _, .some _ p => modal p

theorem inventory (p : TDFOL.Formula L Γ) : needs (DCEC.embed p) = modal p := by
  induction p with
  | atom | equal => rfl
  | all _ _ ih | some _ _ ih | unary _ _ ih => rw [DCEC.embed,needs,ih,modal]
  | binary _ _ _ ih jh => rw [DCEC.embed,needs,ih,jh,modal]

theorem plain (p : TDFOL.Formula L Γ) :
    (modal p).eventLanguage = false ∧ (modal p).higher = false := by
  induction p with
  | atom | equal => exact ⟨rfl,rfl⟩
  | all _ _ ih | some _ _ ih => exact ih
  | unary op _ ih =>
    rw [modal]
    change (_ || _) = _ ∧ (_ || _) = _
    rw [ih.1, ih.2]
    cases op <;> exact ⟨rfl,rfl⟩
  | binary op _ _ ih jh =>
    rw [modal]
    unfold union
    dsimp only
    rw [ih.1, ih.2, jh.1, jh.2]
    cases op <;> exact ⟨rfl,rfl⟩

theorem tdfol (p : TDFOL.Formula L Γ) : accepts .tdfol (DCEC.embed p) = true := by
  rw [accepts,inventory,fits,(plain p).1,(plain p).2]
  rfl

end IPFSLogic.Fragments
