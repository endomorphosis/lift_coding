import LegalLogic.DCEC

/- A bridge with explicit interpretation premises. For each eligible, nonexempt party
   a document must be sent by the deadline in each ideal history. The event model
   must identify exactly those sends. No event or eligibility data is postulated. -/
namespace LegalLogic.Notice
open FOL TDFOL

inductive SortName where
  | party | document
inductive Predicate where
  | eligible | exempt | sends

def language : Language where
  sorts := SortName
  Fn := Empty
  Pred := Predicate
  arity := Empty.elim
  input := fun f => nomatch f
  output := Empty.elim
  width
    | .eligible | .exempt => 1
    | .sends => 2
  column
    | .eligible | .exempt => fun _ => .party
    | .sends => fun i => match i.val with
      | 0 => .party
      | _+1 => .document

abbrev Local := [SortName.party, SortName.document]
abbrev F := Formula language Local

def eligible : F := .atom (.rel Predicate.eligible (fun _ => .var .here))
def exempt : F := .atom (.rel Predicate.exempt (fun _ => .var .here))
def sends : F :=
  .atom (.rel Predicate.sends (fun i =>
    match i with
    | ⟨0, _⟩ => .var .here
    | ⟨_+1, _⟩ => .var (.there .here)))

def obligation (limit : Nat) : Formula language [] :=
  .all SortName.document (.all SortName.party
    (rule .obligation eligible exempt (.between 0 limit sends)))

variable {W E H : Type} (m : TDFOL.Model language W)

abbrev Party := m.facts.domain SortName.party
abbrev Document := m.facts.domain SortName.document

def bind (a : Party m) (d : Document m) : Env m.facts Local :=
  Env.push (Env.push (Env.empty m.facts) d) a

theorem instantiated (limit : Nat) (w : W) (t : Nat)
    (statute : holds m (Env.empty m.facts) (obligation limit) w t)
    (a : Party m) (d : Document m)
    (active : holds m (bind m a d) eligible w t)
    (applies : ¬ holds m (bind m a d) exempt w t)
    (v : W) (ideal : m.ideal w t v) :
    ∃ j, t ≤ j ∧ j ≤ t + limit ∧ holds m (bind m a d) sends v j :=
  statute d a active applies v ideal

theorem event_correspondence (c : DCEC.Context W (Party m) E H)
    (send : Party m → Document m → E)
    (sameIdeals : ∀ a w t v, m.ideal w t v ↔ c.ideal a w t v)
    (sameEvents : ∀ a d w t, holds m (bind m a d) sends w t ↔ c.history.happens w (send a d) t)
    (limit : Nat) (w t) :
    holds m (Env.empty m.facts) (obligation limit) w t ↔
      ∀ (d : Document m) (a : Party m), holds m (bind m a d) eligible w t →
        ¬ holds m (bind m a d) exempt w t →
        DCEC.duty c .obligation a
          (Temporal.between 0 limit (fun v j => c.history.happens v (send a d) j)) w t := by
  constructor
  · intro statement d a active applies v ideal
    obtain ⟨j, lo, hi, fact⟩ := instantiated m limit w t statement a d active applies v
      ((sameIdeals a w t v).mpr ideal)
    exact ⟨j, lo, hi, (sameEvents a d v j).mp fact⟩
  · intro statement
    refine fun d a active applies v ideal => ?_
    obtain ⟨j, lo, hi, event⟩ := statement d a active applies v ((sameIdeals a w t v).mp ideal)
    exact ⟨j, lo, hi, (sameEvents a d v j).mpr event⟩

/-- An exemption in the evaluation history can be absent in the ideal history.
    Moving the exception through the modal operator can strengthen the demand. -/
theorem exception_scope :
    let ideals : Access Bool := fun _ _ v => v = true
    let waived : Claim Bool := fun v _ => v = false
    let send : Claim Bool := fun _ _ => False
    Deontic.guarded (fun _ _ => True) waived (Deontic.apply ideals .obligation send) false 0 ∧
    ¬ Deontic.apply ideals .obligation (fun v j => ¬ waived v j → send v j) false 0 := by
  intro _ _ _
  exact ⟨fun _ h => (h rfl).elim, fun h => h true rfl (by decide : true ≠ false)⟩

/-- The permitted witness may depend on the party. -/
theorem permission_quantifier_scope :
    let r : Access Bool := fun _ _ _ => True
    (∀ a : Bool, Deontic.apply r .permission (fun v _ => v = a) true 0) ∧
    ¬ Deontic.apply r .permission (fun v _ => ∀ a : Bool, v = a) true 0 := by
  intro _
  refine ⟨fun a => ⟨a, True.intro, rfl⟩, ?_⟩
  rintro ⟨_, _, all⟩
  exact Bool.false_ne_true ((all false).symm.trans (all true))

end LegalLogic.Notice
