import LegalLogic.TDFOL

namespace LegalLogic

/- Event calculus on discrete histories. Initiation is strictly earlier than observation.
   Clipping is open at both ends, including when the initial start is zero. A simultaneous
   initiation therefore starts a new interval even if an older interval is clipped. -/
namespace EventCalculus

structure History (W E F : Type) where
  initially : W → F → Prop
  happens : W → E → Nat → Prop
  initiates : W → E → F → Nat → Prop
  terminates : W → E → F → Nat → Prop

variable {W E F : Type} (h : History W E F)

def initiated (w : W) (f : F) (t : Nat) : Prop :=
  ∃ e, h.happens w e t ∧ h.initiates w e f t

def terminated (w : W) (f : F) (t : Nat) : Prop :=
  ∃ e, h.happens w e t ∧ h.terminates w e f t

def clipped (w : W) (s : Nat) (f : F) (t : Nat) : Prop :=
  ∃ j, s < j ∧ j < t ∧ terminated h w f j

def holdsAt (f : F) : Claim W := fun w t =>
  (h.initially w f ∧ ¬ clipped h w 0 f t) ∨
  ∃ s, s < t ∧ initiated h w f s ∧ ¬ clipped h w s f t

theorem initial (w : W) (f : F) : holdsAt h f w 0 ↔ h.initially w f := by
  constructor
  · rintro (⟨a, _⟩ | ⟨s, hs, _⟩)
    · exact a
    · exact (Nat.not_lt_zero s hs).elim
  · exact fun a => Or.inl ⟨a, fun ⟨j, _, lt, _⟩ => Nat.not_lt_zero j lt⟩

theorem next_of_initiation (w : W) (f : F) (s : Nat)
    (start : initiated h w f s) : holdsAt h f w (s+1) := by
  refine Or.inr ⟨s, Nat.lt_succ_self s, start, ?_⟩
  rintro ⟨j, lo, hi, _⟩
  exact Nat.not_lt_of_ge (Nat.le_of_lt_succ hi) lo

theorem interrupted (w : W) (s j t : Nat) (f : F) (lo : s < j) (hi : j < t)
    (stop : terminated h w f j) : clipped h w s f t := ⟨j, lo, hi, stop⟩

theorem persist (w : W) (f : F) (s t : Nat)
    (before : holdsAt h f w s) (le : s ≤ t)
    (quiet : ∀ j, s ≤ j → j < t → ¬ terminated h w f j) : holdsAt h f w t := by
  have extend : ∀ i, ¬ clipped h w i f s → ¬ clipped h w i f t := by
    rintro i no ⟨j, lo, hi, stop⟩
    cases Nat.lt_or_ge j s with
    | inl lt => exact no ⟨j, lo, lt, stop⟩
    | inr ge => exact quiet j ge hi stop
  cases before with
  | inl a => exact Or.inl ⟨a.1, extend 0 a.2⟩
  | inr b =>
    obtain ⟨i, lt, start, no⟩ := b
    exact Or.inr ⟨i, Nat.lt_of_lt_of_le lt le, start, extend i no⟩

/-- Losing the last support requires ruling out later and simultaneous restarts. -/
theorem stop_without_restart (w : W) (f : F) (j t : Nat)
    (pos : 0 < j) (lt : j < t) (stop : terminated h w f j)
    (none : ∀ s, j ≤ s → s < t → ¬ initiated h w f s) : ¬ holdsAt h f w t := by
  rintro (⟨_, no⟩ | ⟨s, slt, start, no⟩)
  · exact no ⟨j, pos, lt, stop⟩
  · cases Nat.lt_or_ge s j with
    | inl lo => exact no ⟨j, lo, lt, stop⟩
    | inr ge => exact none s ge slt start

end EventCalculus

namespace DCEC

inductive Attitude where
  | belief | knowledge | intention | desire | goal
  deriving DecidableEq

inductive Position where
  | supererogation | right | liberty | power | immunity
  deriving DecidableEq

/-- Each attitude has its own alternatives. Legal positions are directed at another
    party and supplied by the interpretation. No position follows from mere permission. -/
structure Context (W Agent Event Fluent : Type) where
  history : EventCalculus.History W Event Fluent
  alternatives : Attitude → Agent → Access W
  ideal : Agent → Access W
  position : Position → Agent → Agent → Claim W → Claim W

variable {W A E F : Type} (m : Context W A E F)

def thinks (kind : Attitude) (a : A) (p : Claim W) : Claim W :=
  Modal.box (m.alternatives kind a) p

def duty (mode : Deontic.Mode) (a : A) (p : Claim W) : Claim W :=
  Deontic.apply (m.ideal a) mode p

/-- A conditional obligation triggered by a known fluent with a deadline in ideal histories. -/
def notifyWithin (a : A) (f : F) (notice : E) (duration : Nat) : Claim W :=
  fun w t => thinks m .knowledge a (EventCalculus.holdsAt m.history f) w t →
    duty m .obligation a (Temporal.between 0 duration (fun v j => m.history.happens v notice j)) w t

theorem factive_knowledge (a : A) (p : Claim W) (w t)
    (access : Modal.Reflexive (m.alternatives .knowledge a))
    (known : thinks m .knowledge a p w t) : p w t :=
  Modal.truth_of_reflexive access known

theorem known_noticed (a : A) (f : F) (notice : E) (n : Nat) (w t)
    (known : thinks m .knowledge a (EventCalculus.holdsAt m.history f) w t)
    (dutyApplies : notifyWithin m a f notice n w t)
    (v : W) (ideal : m.ideal a w t v) :
    ∃ j, t ≤ j ∧ j ≤ t+n ∧ m.history.happens v notice j :=
  dutyApplies known v ideal

theorem beliefs_closed_under_implication (a : A) (p q : Claim W) (w t)
    (imp : thinks m .belief a (fun v j => p v j → q v j) w t)
    (hp : thinks m .belief a p w t) : thinks m .belief a q w t :=
  Modal.distribution imp hp

theorem position_is_directed :
    ∃ m : Context Unit Bool Unit Unit,
      m.position .right true false (fun _ _ => True) () 0 ∧
      ¬ m.position .right false true (fun _ _ => True) () 0 ∧
      ¬ m.position .power true false (fun _ _ => True) () 0 := by
  let h : EventCalculus.History Unit Unit Unit :=
    ⟨fun _ _ => False, fun _ _ _ => False, fun _ _ _ _ => False, fun _ _ _ _ => False⟩
  refine ⟨⟨h, fun _ _ _ _ _ => True, fun _ _ _ _ => True,
      fun k a b p w t => k = .right ∧ a = true ∧ b = false ∧ p w t⟩, ?_⟩
  exact ⟨⟨rfl, rfl, rfl, True.intro⟩, fun h => Bool.false_ne_true h.2.1, fun h => nomatch h.1⟩

end DCEC
end LegalLogic
