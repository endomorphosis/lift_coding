/- Many-sorted terms. Function symbols are rigid, predicate extensions can vary by state.
   The binder context is part of the type, so substitution cannot capture a free variable. -/
namespace LegalLogic.FOL

structure Language where
  sorts : Type
  Fn : Type
  Pred : Type
  arity : Fn → Nat
  input : (f : Fn) → Fin (arity f) → sorts
  output : Fn → sorts
  width : Pred → Nat
  column : (p : Pred) → Fin (width p) → sorts

inductive Var {S : Type} : List S → S → Type
  | here {Γ s} : Var (s :: Γ) s
  | there {Γ s t} : Var Γ s → Var (t :: Γ) s

inductive Term (L : Language) (Γ : List L.sorts) : L.sorts → Type
  | var {s} : Var Γ s → Term L Γ s
  | app (f : L.Fn) (args : ∀ i, Term L Γ (L.input f i)) : Term L Γ (L.output f)

structure Model (L : Language) (State : Type) where
  domain : L.sorts → Type
  function : (f : L.Fn) → (∀ i, domain (L.input f i)) → domain (L.output f)
  relation : (p : L.Pred) → State → (∀ i, domain (L.column p i)) → Prop

variable {L : Language} {State : Type} {Γ Δ : List L.sorts} {s : L.sorts}

def Env (M : Model L State) (Γ : List L.sorts) := ∀ {s}, Var Γ s → M.domain s

def Env.empty (M : Model L State) : Env M [] :=
  fun {_} v => nomatch v

def Env.push {M : Model L State} (ρ : Env M Γ) (x : M.domain s) : Env M (s :: Γ) :=
  fun {_} v => match v with
    | .here => x
    | .there w => ρ w

def Term.eval (M : Model L State) (ρ : Env M Γ) : ∀ {s : L.sorts}, Term L Γ s → M.domain s
  | _, .var v => ρ v
  | _, .app f args => M.function f (fun i => (args i).eval M ρ)

abbrev Renaming {S : Type} (xs ys : List S) := ∀ {s}, Var xs s → Var ys s

def Term.rename (r : Renaming Γ Δ) : ∀ {s : L.sorts}, Term L Γ s → Term L Δ s
  | _, .var v => .var (r v)
  | _, .app f args => .app f (fun i => (args i).rename r)

abbrev Subst (L : Language) (Γ Δ : List L.sorts) := ∀ {s}, Var Γ s → Term L Δ s

def Subst.lift (σ : Subst L Γ Δ) (t : L.sorts) : Subst L (t :: Γ) (t :: Δ) :=
  fun {_} v => match v with
    | .here => .var .here
    | .there w => (σ w).rename (fun {_} => Var.there)

def Term.subst (σ : Subst L Γ Δ) : ∀ {s : L.sorts}, Term L Γ s → Term L Δ s
  | _, .var v => σ v
  | _, .app f args => .app f (fun i => (args i).subst σ)

theorem bound_lookup (M : Model L State) (ρ : Env M Γ) (x : M.domain s) :
    (Term.var .here : Term L (s :: Γ) s).eval M (Env.push ρ x) = x := rfl

theorem free_lookup (M : Model L State) (ρ : Env M Γ) (x : M.domain s) {t : L.sorts}
    (v : Var Γ t) :
    (Term.var (.there v) : Term L (s :: Γ) t).eval M (Env.push ρ x) = ρ v := rfl

theorem substituted_lookup (M : Model L State) (ρ : Env M Δ) (σ : Subst L Γ Δ)
    (v : Var Γ s) :
    ((Term.var v).subst σ).eval M ρ = (σ v).eval M ρ := rfl

inductive Atom (L : Language) (Γ : List L.sorts) where
  | equal {s : L.sorts} : ∀ {s : L.sorts}, Term L Γ s → Term L Γ s → Atom L Γ
  | rel (p : L.Pred) (args : ∀ i, Term L Γ (L.column p i)) : Atom L Γ

def Atom.holds (M : Model L State) (ρ : Env M Γ) (w : State) : Atom L Γ → Prop
  | .equal x y => x.eval M ρ = y.eval M ρ
  | .rel p args => M.relation p w (fun i => (args i).eval M ρ)

end LegalLogic.FOL
