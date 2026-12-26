import LegalLogic.FOL

/- Infinite discrete time with a named trace. Variables denote rigid objects.
   All temporal intervals include the evaluation instant unless stated otherwise. -/
namespace LegalLogic

abbrev Claim (World : Type) := World → Nat → Prop
abbrev Access (World : Type) := World → Nat → World → Prop

namespace Temporal
variable {W : Type}

def always (p : Claim W) : Claim W := fun w t => ∀ j, t ≤ j → p w j
def eventually (p : Claim W) : Claim W := fun w t => ∃ j, t ≤ j ∧ p w j
def next (p : Claim W) : Claim W := fun w t => p w (t+1)
def strongUntil (p q : Claim W) : Claim W :=
  fun w t => ∃ j, t ≤ j ∧ q w j ∧ ∀ k, t ≤ k → k < j → p w k
def since (p q : Claim W) : Claim W :=
  fun w t => ∃ j, j ≤ t ∧ q w j ∧ ∀ k, j < k → k ≤ t → p w k
def weakUntil (p q : Claim W) : Claim W :=
  fun w t => strongUntil p q w t ∨ always p w t
def release (p q : Claim W) : Claim W :=
  fun w t => weakUntil q (fun v j => p v j ∧ q v j) w t
def between (lo hi : Nat) (p : Claim W) : Claim W :=
  fun w t => ∃ j, t + lo ≤ j ∧ j ≤ t + hi ∧ p w j

theorem always_now {p : Claim W} {w t} (h : always p w t) : p w t := h t (Nat.le_refl _)

theorem until_implies_eventually {p q : Claim W} {w t} (h : strongUntil p q w t) :
    eventually q w t := by
  obtain ⟨j, hj, hq, _⟩ := h
  exact ⟨j, hj, hq⟩

theorem weak_without_strong :
    weakUntil (fun (_ : Unit) _ => True) (fun _ _ => False) () 0 ∧
    ¬ strongUntil (fun (_ : Unit) _ => True) (fun _ _ => False) () 0 :=
  ⟨Or.inr (fun _ _ => True.intro), fun ⟨_, _, f, _⟩ => f⟩

theorem exact_instant (n : Nat) (p : Claim W) (w t) :
    between n n p w t ↔ p w (t+n) := by
  constructor
  · intro h
    obtain ⟨j, low, high, a⟩ := h
    exact (Nat.le_antisymm high low) ▸ a
  · exact fun h => ⟨t+n, Nat.le_refl _, Nat.le_refl _, h⟩

theorem deadline_endpoint :
    between 0 3 (fun (_ : Unit) j => j = 8) () 5 ∧
    ¬ between 0 2 (fun (_ : Unit) j => j = 8) () 5 := by
  refine ⟨⟨8, by decide, by decide, rfl⟩, ?_⟩
  intro h
  obtain ⟨j, _, high, hj⟩ := h
  exact (by decide : ¬ (8 ≤ 5+2)) (hj ▸ high)

end Temporal

namespace Modal
variable {W : Type}

def box (r : Access W) (p : Claim W) : Claim W := fun w t => ∀ v, r w t v → p v t
def diamond (r : Access W) (p : Claim W) : Claim W := fun w t => ∃ v, r w t v ∧ p v t
def Serial (r : Access W) := ∀ w t, ∃ v, r w t v
def Reflexive (r : Access W) := ∀ w t, r w t w

theorem distribution {r : Access W} {p q : Claim W} {w t}
    (hi : box r (fun v j => p v j → q v j) w t) (hp : box r p w t) :
    box r q w t := fun v hv => hi v hv (hp v hv)

theorem truth_of_reflexive {r : Access W} {p : Claim W} {w t}
    (hr : Reflexive r) (h : box r p w t) : p w t := h w (hr w t)

end Modal

namespace Deontic
variable {W : Type}

inductive Mode where
  | obligation | permission | prohibition
  deriving DecidableEq

def apply (ideals : Access W) (mode : Mode) (p : Claim W) : Claim W :=
  match mode with
  | .obligation => Modal.box ideals p
  | .permission => Modal.diamond ideals p
  | .prohibition => Modal.box ideals (fun w t => ¬ p w t)

/-- Conditions and exceptions govern applicability here, before changing worlds. -/
def guarded (condition exception consequent : Claim W) : Claim W :=
  fun w t => condition w t → ¬ exception w t → consequent w t

theorem permission_of_obligation {r : Access W} {p : Claim W} {w t}
    (hr : Modal.Serial r) (h : apply r .obligation p w t) :
    apply r .permission p w t := by
  obtain ⟨v, hv⟩ := hr w t
  exact ⟨v, hv, h v hv⟩

theorem prohibition_iff_no_permission (r : Access W) (p : Claim W) (w t) :
    apply r .prohibition p w t ↔ ¬ apply r .permission p w t :=
  ⟨fun h ⟨v, hv, hp⟩ => h v hv hp, fun h v hv hp => h ⟨v, hv, hp⟩⟩

theorem seriality_matters :
    apply (fun (_ : Unit) _ _ => False) .obligation (fun _ _ => False) () 0 ∧
    ¬ apply (fun (_ : Unit) _ _ => False) .permission (fun _ _ => False) () 0 :=
  ⟨fun _ h => h, fun ⟨_, _, h⟩ => h⟩

theorem permission_without_obligation :
    apply (fun (_ : Bool) _ _ => True) .permission (fun w _ => w = true) false 0 ∧
    ¬ apply (fun (_ : Bool) _ _ => True) .obligation (fun w _ => w = true) false 0 :=
  ⟨⟨true, True.intro, rfl⟩, fun h => Bool.false_ne_true (h false True.intro)⟩

end Deontic

namespace TDFOL
open FOL

/-- The same object identities persist across possible histories and instants. -/
structure Model (L : Language) (W : Type) where
  facts : FOL.Model L (W × Nat)
  ideal : Access W

inductive Formula (L : Language) : List L.sorts → Type where
  | atom {Γ} : Atom L Γ → Formula L Γ
  | bottom {Γ} : Formula L Γ
  | neg {Γ} : Formula L Γ → Formula L Γ
  | conj {Γ} : Formula L Γ → Formula L Γ → Formula L Γ
  | disj {Γ} : Formula L Γ → Formula L Γ → Formula L Γ
  | imp {Γ} : Formula L Γ → Formula L Γ → Formula L Γ
  | iff {Γ} : Formula L Γ → Formula L Γ → Formula L Γ
  | xor {Γ} : Formula L Γ → Formula L Γ → Formula L Γ
  | all {Γ} (s : L.sorts) : Formula L (s :: Γ) → Formula L Γ
  | some {Γ} (s : L.sorts) : Formula L (s :: Γ) → Formula L Γ
  | norm {Γ} : Deontic.Mode → Formula L Γ → Formula L Γ
  | always {Γ} : Formula L Γ → Formula L Γ
  | eventually {Γ} : Formula L Γ → Formula L Γ
  | next {Γ} : Formula L Γ → Formula L Γ
  | until {Γ} : Formula L Γ → Formula L Γ → Formula L Γ
  | since {Γ} : Formula L Γ → Formula L Γ → Formula L Γ
  | weakUntil {Γ} : Formula L Γ → Formula L Γ → Formula L Γ
  | release {Γ} : Formula L Γ → Formula L Γ → Formula L Γ
  | between {Γ} (lo hi : Nat) : Formula L Γ → Formula L Γ

variable {L : Language} {W : Type} {Γ : List L.sorts}

def holds (M : Model L W) : ∀ {Δ : List L.sorts}, Env M.facts Δ → Formula L Δ → Claim W
  | _, ρ, .atom a => fun w t => a.holds M.facts ρ (w, t)
  | _, _, .bottom => fun _ _ => False
  | _, ρ, .neg p => fun w t => ¬ holds M ρ p w t
  | _, ρ, .conj p q => fun w t => holds M ρ p w t ∧ holds M ρ q w t
  | _, ρ, .disj p q => fun w t => holds M ρ p w t ∨ holds M ρ q w t
  | _, ρ, .imp p q => fun w t => holds M ρ p w t → holds M ρ q w t
  | _, ρ, .iff p q => fun w t => holds M ρ p w t ↔ holds M ρ q w t
  | _, ρ, .xor p q => fun w t => (holds M ρ p w t ∧ ¬holds M ρ q w t) ∨
                                  (holds M ρ q w t ∧ ¬holds M ρ p w t)
  | _, ρ, .all s p => fun w t => ∀ x : M.facts.domain s, holds M (Env.push ρ x) p w t
  | _, ρ, .some s p => fun w t => ∃ x : M.facts.domain s, holds M (Env.push ρ x) p w t
  | _, ρ, .norm mode p => Deontic.apply M.ideal mode (holds M ρ p)
  | _, ρ, .always p => Temporal.always (holds M ρ p)
  | _, ρ, .eventually p => Temporal.eventually (holds M ρ p)
  | _, ρ, .next p => Temporal.next (holds M ρ p)
  | _, ρ, .until p q => Temporal.strongUntil (holds M ρ p) (holds M ρ q)
  | _, ρ, .since p q => Temporal.since (holds M ρ p) (holds M ρ q)
  | _, ρ, .weakUntil p q => Temporal.weakUntil (holds M ρ p) (holds M ρ q)
  | _, ρ, .release p q => Temporal.release (holds M ρ p) (holds M ρ q)
  | _, ρ, .between lo hi p => Temporal.between lo hi (holds M ρ p)

def rule (mode : Deontic.Mode) (condition exception body : Formula L Γ) : Formula L Γ :=
  .imp condition (.imp (.neg exception) (.norm mode body))

theorem rule_denotation (M : Model L W) (ρ : Env M.facts Γ) (mode : Deontic.Mode)
    (c e b : Formula L Γ) (w t) :
    holds M ρ (rule mode c e b) w t ↔
      Deontic.guarded (holds M ρ c) (holds M ρ e) (Deontic.apply M.ideal mode (holds M ρ b)) w t :=
  Iff.rfl

theorem instantiate (M : Model L W) (ρ : Env M.facts Γ) (s : L.sorts)
    (f : Formula L (s :: Γ)) (w t) (a : M.facts.domain s)
    (h : holds M ρ (.all s f) w t) : holds M (Env.push ρ a) f w t := h a

theorem obligation_forall (M : Model L W) (ρ : Env M.facts Γ) (s : L.sorts)
    (f : Formula L (s :: Γ)) (w t) :
    holds M ρ (.norm .obligation (.all s f)) w t ↔
      holds M ρ (.all s (.norm .obligation f)) w t :=
  ⟨fun h a v hv => h v hv a, fun h v hv a => h a v hv⟩

end TDFOL
end LegalLogic
