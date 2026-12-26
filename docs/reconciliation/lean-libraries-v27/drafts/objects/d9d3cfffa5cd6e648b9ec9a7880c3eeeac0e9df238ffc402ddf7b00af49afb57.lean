import IPFSLogic.TDFOLCalculus
import IPFSLogic.Instantiation

/- Renaming, weakening and the quantifier rules use exactly the same
   simultaneous substitution as quantified DCEC. The maintained
   Extensional condition asks only for logical agreement of predicate
   applications. No equality between propositions is needed. -/
set_option autoImplicit false
namespace IPFSLogic.TDFOL

variable {L : Signature} {W : Type}

abbrev Rename (Γ Δ : List Kind) := ∀ (k : Kind), Ref Γ k → Ref Δ k

def liftRename {Γ Δ : List Kind} {k : Kind} (ρ : Rename Γ Δ) :
    Rename (k :: Γ) (k :: Δ)
  | _, .here => .here
  | _, .there i => .there (ρ _ i)

def renameSubst {Γ Δ : List Kind} (L : Signature) (ρ : Rename Γ Δ) :
    Subst L Γ Δ := fun j i => .var (ρ j i)

def mapTerm {Γ Δ : List Kind} {k : Kind} (ρ : Rename Γ Δ) :
    Term L Γ k → Term L Δ k := replaceTerm (renameSubst L ρ)

def mapFormula {Γ Δ : List Kind} (ρ : Rename Γ Δ) :
    Formula L Γ → Formula L Δ := replaceAll (renameSubst L ρ)

def wkFormula {Γ : List Kind} {k₀ : Kind} :
    Formula L Γ → Formula L (k₀ :: Γ) :=
  mapFormula (fun _ i => .there i)

theorem enter_renaming {Γ Δ : List Kind} (ρ : Rename Γ Δ)
    (k : Kind) (j : Kind) (i : Ref (k :: Γ) j) :
    enter k (renameSubst L ρ) j i = renameSubst L (liftRename ρ) j i := by
  cases i <;> rfl

def instantiateAt {Δ : List Kind} {k : Kind} (s : Term L Δ k)
    (body : Formula L (k :: Δ)) : Formula L Δ :=
  replaceAll (plug s) body

variable {m : Model L W}

theorem value_congr (ex : Extensional m) {Γ : List Kind}
    {v₁ v₂ : Values m.domain Γ}
    (hv : ∀ (j : Kind) (i : Ref Γ j), v₁ j i = v₂ j i)
    {k : Kind} (s : Term L Γ k) : value m v₁ s = value m v₂ s := by
  induction s with
  | var i => exact hv _ i
  | app f _ ih => exact ex.symbol f _ _ ih

def renameVal {Γ Δ : List Kind} (ρ : Rename Γ Δ)
    (v : Values m.domain Δ) : Values m.domain Γ :=
  fun j i => v j (ρ j i)

theorem value_mapTerm (ex : Extensional m) {Γ Δ : List Kind}
    (ρ : Rename Γ Δ) (v : Values m.domain Δ) {k : Kind} (s : Term L Γ k) :
    value m v (mapTerm ρ s) = value m (renameVal ρ v) s :=
  replace_value ex (σ := renameSubst L ρ) (fun _ _ => rfl) s

def substVal {Γ Δ : List Kind} (σ : Subst L Γ Δ)
    (v : Values m.domain Δ) : Values m.domain Γ :=
  fun j i => value m v (σ j i)

theorem value_substTerm (ex : Extensional m) {Γ Δ : List Kind}
    (σ : Subst L Γ Δ) (v : Values m.domain Δ) {k : Kind} (s : Term L Γ k) :
    value m v (replaceTerm σ s) = value m (substVal σ v) s :=
  replace_value ex (σ := σ) (fun _ _ => rfl) s

theorem holds_congr (ex : Extensional m) {Γ : List Kind}
    (p : Formula L Γ) {v₁ v₂ : Values m.domain Γ}
    (hv : ∀ (j : Kind) (i : Ref Γ j), v₁ j i = v₂ j i)
    (w : W) (t : Nat) : holds m v₁ p w t ↔ holds m v₂ p w t := by
  have h₁ : Matches m (identity L Γ) v₁ v₁ := fun _ _ => rfl
  have h₂ : Matches m (identity L Γ) v₂ v₁ := hv
  exact (substitution ex h₁ p w t).symm.trans (substitution ex h₂ p w t)

theorem holds_mapFormula (ex : Extensional m) {Γ : List Kind}
    (p : Formula L Γ) {Δ : List Kind} (ρ : Rename Γ Δ)
    (v : Values m.domain Δ) (w : W) (t : Nat) :
    holds m v (mapFormula ρ p) w t ↔ holds m (renameVal ρ v) p w t :=
  substitution ex (σ := renameSubst L ρ)
    (v := renameVal ρ v) (u := v) (fun _ _ => rfl) p w t

theorem holds_substFormula (ex : Extensional m) {Γ : List Kind}
    (p : Formula L Γ) {Δ : List Kind} (σ : Subst L Γ Δ)
    (v : Values m.domain Δ) (w : W) (t : Nat) :
    holds m v (replaceAll σ p) w t ↔ holds m (substVal σ v) p w t :=
  substitution ex (σ := σ) (v := substVal σ v) (u := v) (fun _ _ => rfl) p w t

theorem holds_instantiate (ex : Extensional m) {Δ : List Kind}
    (v : Values m.domain Δ) {k : Kind} (s : Term L Δ k)
    (body : Formula L (k :: Δ)) (w : W) (t : Nat) :
    holds m v (instantiateAt s body) w t ↔
      holds m (extend v (value m v s)) body w t :=
  substitution ex (plug_matches s v) body w t

theorem holds_wk (ex : Extensional m) {Γ : List Kind} {k₀ : Kind}
    (v : Values m.domain Γ) (x : m.domain k₀) (q : Formula L Γ)
    (w : W) (t : Nat) :
    holds m (extend v x) (wkFormula (k₀ := k₀) q) w t ↔ holds m v q w t :=
  holds_mapFormula ex q (fun _ i => .there i) (extend v x) w t
