import IPFSLogic.TDFOLCalculus

/- Renaming and substitution for the deep TDFOL syntax. Argument tuples are
   dependent functions, so proving that interpretation respects pointwise
   equal argument tuples by function extensionality would depend on
   `Quot.sound`. Instead, congruence of interpretation and extension is
   carried as an explicit `Extensional` hypothesis on the model, and every
   result below is stated pointwise, which keeps these proofs axiom-free. -/
set_option autoImplicit false
namespace IPFSLogic.TDFOL

variable {L : Signature} {W : Type}

structure Extensional (m : Model L W) : Prop where
  interpret_congr : ∀ {args : List Kind} {k : Kind} (f : L.symbol args k)
    {X Y : Values m.domain args},
    (∀ (j : Kind) (i : Ref args j), X j i = Y j i) →
      m.interpret f X = m.interpret f Y
  extension_congr : ∀ {args : List Kind} (p : L.predicate args)
    {X Y : Values m.domain args},
    (∀ (j : Kind) (i : Ref args j), X j i = Y j i) →
      ∀ w t, m.extension p X w t = m.extension p Y w t

abbrev Rename (Γ Δ : List Kind) := ∀ (k : Kind), Ref Γ k → Ref Δ k

def liftRename {Γ Δ : List Kind} {k : Kind} (ρ : Rename Γ Δ) :
    Rename (k :: Γ) (k :: Δ)
  | _, .here => .here
  | _, .there i => .there (ρ _ i)

def mapTerm {Γ Δ : List Kind} {k : Kind} (ρ : Rename Γ Δ) :
    Term L Γ k → Term L Δ k
  | .var i => .var (ρ _ i)
  | .app f ts => .app f (fun (j : Kind) (i : Ref _ j) => mapTerm ρ (ts j i))

def wkTerm {Γ : List Kind} {k k₀ : Kind} : Term L Γ k → Term L (k₀ :: Γ) k :=
  fun s => mapTerm (fun _ i => .there i) s

def mapFormula {Γ Δ : List Kind} (ρ : Rename Γ Δ) :
    Formula L Γ → Formula L Δ
  | .atom p ts => .atom p (fun (j : Kind) (i : Ref _ j) => mapTerm ρ (ts j i))
  | .equal s t => .equal (mapTerm ρ s) (mapTerm ρ t)
  | .unary op p => .unary op (mapFormula ρ p)
  | .binary op p q => .binary op (mapFormula ρ p) (mapFormula ρ q)
  | .all k body => .all k (mapFormula (liftRename ρ) body)
  | .some k body => .some k (mapFormula (liftRename ρ) body)

def wkFormula {Γ : List Kind} {k₀ : Kind} :
    Formula L Γ → Formula L (k₀ :: Γ) :=
  fun p => mapFormula (fun _ i => .there i) p

abbrev Subst (L : Signature) (Γ Δ : List Kind) :=
  ∀ (k : Kind), Ref Γ k → Term L Δ k

def liftSubst {Γ Δ : List Kind} {k : Kind} (σ : Subst L Γ Δ) :
    Subst L (k :: Γ) (k :: Δ)
  | _, .here => .var .here
  | _, .there i => mapTerm (fun _ j => .there j) (σ _ i)

def substTerm {Γ Δ : List Kind} {k : Kind} (σ : Subst L Γ Δ) :
    Term L Γ k → Term L Δ k
  | .var i => σ _ i
  | .app f ts => .app f (fun (j : Kind) (i : Ref _ j) => substTerm σ (ts j i))

def substFormula {Γ Δ : List Kind} (σ : Subst L Γ Δ) :
    Formula L Γ → Formula L Δ
  | .atom p ts => .atom p (fun (j : Kind) (i : Ref _ j) => substTerm σ (ts j i))
  | .equal s t => .equal (substTerm σ s) (substTerm σ t)
  | .unary op p => .unary op (substFormula σ p)
  | .binary op p q => .binary op (substFormula σ p) (substFormula σ q)
  | .all k body => .all k (substFormula (liftSubst σ) body)
  | .some k body => .some k (substFormula (liftSubst σ) body)

def headSubst {Δ : List Kind} {k : Kind} (s : Term L Δ k) :
    Subst L (k :: Δ) Δ
  | _, .here => s
  | _, .there i => .var i

def instantiateAt {Δ : List Kind} {k : Kind} (s : Term L Δ k)
    (body : Formula L (k :: Δ)) : Formula L Δ :=
  substFormula (headSubst s) body

variable {m : Model L W}

theorem value_congr (ex : Extensional m) {Γ : List Kind}
    {v₁ v₂ : Values m.domain Γ}
    (hv : ∀ (j : Kind) (i : Ref Γ j), v₁ j i = v₂ j i)
    {k : Kind} (s : Term L Γ k) : value m v₁ s = value m v₂ s := by
  induction s with
  | var i => exact hv _ i
  | app f _ ih => exact ex.interpret_congr f (fun j i => ih j i)

def renameVal {Γ Δ : List Kind} (ρ : Rename Γ Δ)
    (v : Values m.domain Δ) : Values m.domain Γ :=
  fun j i => v j (ρ j i)

theorem value_mapTerm (ex : Extensional m) {Γ Δ : List Kind}
    (ρ : Rename Γ Δ) (v : Values m.domain Δ) {k : Kind} (s : Term L Γ k) :
    value m v (mapTerm ρ s) = value m (renameVal ρ v) s := by
  induction s with
  | var _ => rfl
  | app f _ ih => exact ex.interpret_congr f (fun j i => ih j i)

def substVal {Γ Δ : List Kind} (σ : Subst L Γ Δ)
    (v : Values m.domain Δ) : Values m.domain Γ :=
  fun j i => value m v (σ j i)

theorem value_substTerm (ex : Extensional m) {Γ Δ : List Kind}
    (σ : Subst L Γ Δ) (v : Values m.domain Δ) {k : Kind} (s : Term L Γ k) :
    value m v (substTerm σ s) = value m (substVal σ v) s := by
  induction s with
  | var _ => rfl
  | app f _ ih => exact ex.interpret_congr f (fun j i => ih j i)

theorem holds_congr (ex : Extensional m) {Γ : List Kind}
    (p : Formula L Γ) :
    ∀ {v₁ v₂ : Values m.domain Γ},
      (∀ (j : Kind) (i : Ref Γ j), v₁ j i = v₂ j i) →
      ∀ (w : W) (t : Nat), holds m v₁ p w t ↔ holds m v₂ p w t := by
  induction p with
  | atom p ts =>
    intro _ _ hv w t
    exact Iff.of_eq
      (ex.extension_congr p (fun j i => value_congr ex hv (ts j i)) w t)
  | equal s t =>
    intro _ _ hv _ _
    exact ⟨fun h => (value_congr ex hv s).symm.trans
          (h.trans (value_congr ex hv t)),
        fun h => (value_congr ex hv s).trans
          (h.trans (value_congr ex hv t).symm)⟩
  | unary op p ih =>
    intro _ _ hv w t
    cases op
    · exact not_congr (ih hv w t)
    · exact ⟨fun h u hu => (ih hv u t).mp (h u hu),
        fun h u hu => (ih hv u t).mpr (h u hu)⟩
    · exact ⟨fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih hv u t).mp hp⟩,
        fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih hv u t).mpr hp⟩⟩
    · exact ⟨fun h u hu hp => h u hu ((ih hv u t).mpr hp),
        fun h u hu hp => h u hu ((ih hv u t).mp hp)⟩
    · exact ⟨fun h u hu => (ih hv w u).mp (h u hu),
        fun h u hu => (ih hv w u).mpr (h u hu)⟩
    · exact ⟨fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih hv w u).mp hp⟩,
        fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih hv w u).mpr hp⟩⟩
    · exact ih hv w (t+1)
  | binary op p q ihp ihq =>
    intro _ _ hv w t
    have hp := ihp hv w
    have hq := ihq hv w
    cases op
    · exact and_congr (hp t) (hq t)
    · exact or_congr (hp t) (hq t)
    · exact ⟨fun h x => (hq t).mp (h ((hp t).mpr x)),
        fun h x => (hq t).mpr (h ((hp t).mp x))⟩
    · exact ⟨fun h => ⟨fun x => (hq t).mp (h.1 ((hp t).mpr x)),
          fun x => (hp t).mp (h.2 ((hq t).mpr x))⟩,
        fun h => ⟨fun x => (hq t).mpr (h.1 ((hp t).mp x)),
          fun x => (hp t).mpr (h.2 ((hq t).mp x))⟩⟩
    · exact and_congr (or_congr (hp t) (hq t))
        (not_congr (and_congr (hp t) (hq t)))
    · exact ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mp h1, fun x hx lt => (hp x).mp (h2 x hx lt)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mpr h1, fun x hx lt => (hp x).mpr (h2 x hx lt)⟩⟩
    · exact ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mp h1, fun x hx lt => (hp x).mp (h2 x hx lt)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mpr h1, fun x hx lt => (hp x).mpr (h2 x hx lt)⟩⟩
    · exact or_congr
        ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mp h1, fun x hx lt => (hp x).mp (h2 x hx lt)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mpr h1, fun x hx lt => (hp x).mpr (h2 x hx lt)⟩⟩
        ⟨fun h u hu => (hp u).mp (h u hu), fun h u hu => (hp u).mpr (h u hu)⟩
    · exact not_congr ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, fun x => h1 ((hq u).mpr x),
            fun x hx lt y => h2 x hx lt ((hp x).mpr y)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, fun x => h1 ((hq u).mp x),
            fun x hx lt y => h2 x hx lt ((hp x).mp y)⟩⟩
  | all k body ih =>
    intro v₁ v₂ hv w t
    have step : ∀ x : m.domain k,
        holds m (extend v₁ x) body w t ↔ holds m (extend v₂ x) body w t :=
      fun x => ih (v₁ := extend v₁ x) (v₂ := extend v₂ x)
        (fun j i => by
          cases i with
          | here => rfl
          | there i => exact hv j i) w t
    exact ⟨fun h x => (step x).mp (h x), fun h x => (step x).mpr (h x)⟩
  | some k body ih =>
    intro v₁ v₂ hv w t
    have step : ∀ x : m.domain k,
        holds m (extend v₁ x) body w t ↔ holds m (extend v₂ x) body w t :=
      fun x => ih (v₁ := extend v₁ x) (v₂ := extend v₂ x)
        (fun j i => by
          cases i with
          | here => rfl
          | there i => exact hv j i) w t
    exact ⟨fun ⟨x, hx⟩ => ⟨x, (step x).mp hx⟩,
      fun ⟨x, hx⟩ => ⟨x, (step x).mpr hx⟩⟩

theorem holds_mapFormula (ex : Extensional m) {Γ : List Kind}
    (p : Formula L Γ) :
    ∀ {Δ : List Kind} (ρ : Rename Γ Δ) (v : Values m.domain Δ) (w : W) (t : Nat),
      holds m v (mapFormula ρ p) w t ↔ holds m (renameVal ρ v) p w t := by
  induction p with
  | atom p ts =>
    intro _ ρ v w t
    exact Iff.of_eq
      (ex.extension_congr p (fun j i => value_mapTerm ex ρ v (ts j i)) w t)
  | equal s t =>
    intro _ ρ v _ _
    exact ⟨fun h => (value_mapTerm ex ρ v s).symm.trans
          (h.trans (value_mapTerm ex ρ v t)),
        fun h => (value_mapTerm ex ρ v s).trans
          (h.trans (value_mapTerm ex ρ v t).symm)⟩
  | unary op p ih =>
    intro _ ρ v w t
    cases op
    · exact not_congr (ih ρ v w t)
    · exact ⟨fun h u hu => (ih ρ v u t).mp (h u hu),
        fun h u hu => (ih ρ v u t).mpr (h u hu)⟩
    · exact ⟨fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih ρ v u t).mp hp⟩,
        fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih ρ v u t).mpr hp⟩⟩
    · exact ⟨fun h u hu hp => h u hu ((ih ρ v u t).mpr hp),
        fun h u hu hp => h u hu ((ih ρ v u t).mp hp)⟩
    · exact ⟨fun h u hu => (ih ρ v w u).mp (h u hu),
        fun h u hu => (ih ρ v w u).mpr (h u hu)⟩
    · exact ⟨fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih ρ v w u).mp hp⟩,
        fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih ρ v w u).mpr hp⟩⟩
    · exact ih ρ v w (t+1)
  | binary op p q ihp ihq =>
    intro _ ρ v w t
    have hp := ihp ρ v w
    have hq := ihq ρ v w
    cases op
    · exact and_congr (hp t) (hq t)
    · exact or_congr (hp t) (hq t)
    · exact ⟨fun h x => (hq t).mp (h ((hp t).mpr x)),
        fun h x => (hq t).mpr (h ((hp t).mp x))⟩
    · exact ⟨fun h => ⟨fun x => (hq t).mp (h.1 ((hp t).mpr x)),
          fun x => (hp t).mp (h.2 ((hq t).mpr x))⟩,
        fun h => ⟨fun x => (hq t).mpr (h.1 ((hp t).mp x)),
          fun x => (hp t).mpr (h.2 ((hq t).mp x))⟩⟩
    · exact and_congr (or_congr (hp t) (hq t))
        (not_congr (and_congr (hp t) (hq t)))
    · exact ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mp h1, fun x hx lt => (hp x).mp (h2 x hx lt)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mpr h1, fun x hx lt => (hp x).mpr (h2 x hx lt)⟩⟩
    · exact ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mp h1, fun x hx lt => (hp x).mp (h2 x hx lt)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mpr h1, fun x hx lt => (hp x).mpr (h2 x hx lt)⟩⟩
    · exact or_congr
        ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mp h1, fun x hx lt => (hp x).mp (h2 x hx lt)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mpr h1, fun x hx lt => (hp x).mpr (h2 x hx lt)⟩⟩
        ⟨fun h u hu => (hp u).mp (h u hu), fun h u hu => (hp u).mpr (h u hu)⟩
    · exact not_congr ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, fun x => h1 ((hq u).mpr x),
            fun x hx lt y => h2 x hx lt ((hp x).mpr y)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, fun x => h1 ((hq u).mp x),
            fun x hx lt y => h2 x hx lt ((hp x).mp y)⟩⟩
  | all k body ih =>
    intro Δ ρ v w t
    have step : ∀ x : m.domain k,
        holds m (extend v x) (mapFormula (liftRename ρ) body) w t ↔
          holds m (extend (renameVal ρ v) x) body w t :=
      fun x => (ih (liftRename ρ) (extend v x) w t).trans
        (holds_congr ex body (fun j i => by
          cases i with
          | here => rfl
          | there i => rfl) w t)
    exact ⟨fun h x => (step x).mp (h x), fun h x => (step x).mpr (h x)⟩
  | some k body ih =>
    intro Δ ρ v w t
    have step : ∀ x : m.domain k,
        holds m (extend v x) (mapFormula (liftRename ρ) body) w t ↔
          holds m (extend (renameVal ρ v) x) body w t :=
      fun x => (ih (liftRename ρ) (extend v x) w t).trans
        (holds_congr ex body (fun j i => by
          cases i with
          | here => rfl
          | there i => rfl) w t)
    exact ⟨fun ⟨x, hx⟩ => ⟨x, (step x).mp hx⟩,
      fun ⟨x, hx⟩ => ⟨x, (step x).mpr hx⟩⟩

theorem holds_substFormula (ex : Extensional m) {Γ : List Kind}
    (p : Formula L Γ) :
    ∀ {Δ : List Kind} (σ : Subst L Γ Δ) (v : Values m.domain Δ) (w : W) (t : Nat),
      holds m v (substFormula σ p) w t ↔ holds m (substVal σ v) p w t := by
  induction p with
  | atom p ts =>
    intro _ σ v w t
    exact Iff.of_eq
      (ex.extension_congr p (fun j i => value_substTerm ex σ v (ts j i)) w t)
  | equal s t =>
    intro _ σ v _ _
    exact ⟨fun h => (value_substTerm ex σ v s).symm.trans
          (h.trans (value_substTerm ex σ v t)),
        fun h => (value_substTerm ex σ v s).trans
          (h.trans (value_substTerm ex σ v t).symm)⟩
  | unary op p ih =>
    intro _ σ v w t
    cases op
    · exact not_congr (ih σ v w t)
    · exact ⟨fun h u hu => (ih σ v u t).mp (h u hu),
        fun h u hu => (ih σ v u t).mpr (h u hu)⟩
    · exact ⟨fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih σ v u t).mp hp⟩,
        fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih σ v u t).mpr hp⟩⟩
    · exact ⟨fun h u hu hp => h u hu ((ih σ v u t).mpr hp),
        fun h u hu hp => h u hu ((ih σ v u t).mp hp)⟩
    · exact ⟨fun h u hu => (ih σ v w u).mp (h u hu),
        fun h u hu => (ih σ v w u).mpr (h u hu)⟩
    · exact ⟨fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih σ v w u).mp hp⟩,
        fun ⟨u, hu, hp⟩ => ⟨u, hu, (ih σ v w u).mpr hp⟩⟩
    · exact ih σ v w (t+1)
  | binary op p q ihp ihq =>
    intro _ σ v w t
    have hp := ihp σ v w
    have hq := ihq σ v w
    cases op
    · exact and_congr (hp t) (hq t)
    · exact or_congr (hp t) (hq t)
    · exact ⟨fun h x => (hq t).mp (h ((hp t).mpr x)),
        fun h x => (hq t).mpr (h ((hp t).mp x))⟩
    · exact ⟨fun h => ⟨fun x => (hq t).mp (h.1 ((hp t).mpr x)),
          fun x => (hp t).mp (h.2 ((hq t).mpr x))⟩,
        fun h => ⟨fun x => (hq t).mpr (h.1 ((hp t).mp x)),
          fun x => (hp t).mpr (h.2 ((hq t).mp x))⟩⟩
    · exact and_congr (or_congr (hp t) (hq t))
        (not_congr (and_congr (hp t) (hq t)))
    · exact ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mp h1, fun x hx lt => (hp x).mp (h2 x hx lt)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mpr h1, fun x hx lt => (hp x).mpr (h2 x hx lt)⟩⟩
    · exact ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mp h1, fun x hx lt => (hp x).mp (h2 x hx lt)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mpr h1, fun x hx lt => (hp x).mpr (h2 x hx lt)⟩⟩
    · exact or_congr
        ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mp h1, fun x hx lt => (hp x).mp (h2 x hx lt)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, (hq u).mpr h1, fun x hx lt => (hp x).mpr (h2 x hx lt)⟩⟩
        ⟨fun h u hu => (hp u).mp (h u hu), fun h u hu => (hp u).mpr (h u hu)⟩
    · exact not_congr ⟨fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, fun x => h1 ((hq u).mpr x),
            fun x hx lt y => h2 x hx lt ((hp x).mpr y)⟩,
        fun ⟨u, hu, h1, h2⟩ =>
          ⟨u, hu, fun x => h1 ((hq u).mp x),
            fun x hx lt y => h2 x hx lt ((hp x).mp y)⟩⟩
  | all k body ih =>
    intro Δ σ v w t
    have step : ∀ x : m.domain k,
        holds m (extend v x) (substFormula (liftSubst σ) body) w t ↔
          holds m (extend (substVal σ v) x) body w t :=
      fun x => (ih (liftSubst σ) (extend v x) w t).trans
        (holds_congr ex body (fun j i => by
          cases i with
          | here => rfl
          | there i =>
            exact (value_mapTerm ex _ _ _).trans
              (value_congr ex (fun j r => rfl) _)) w t)
    exact ⟨fun h x => (step x).mp (h x), fun h x => (step x).mpr (h x)⟩
  | some k body ih =>
    intro Δ σ v w t
    have step : ∀ x : m.domain k,
        holds m (extend v x) (substFormula (liftSubst σ) body) w t ↔
          holds m (extend (substVal σ v) x) body w t :=
      fun x => (ih (liftSubst σ) (extend v x) w t).trans
        (holds_congr ex body (fun j i => by
          cases i with
          | here => rfl
          | there i =>
            exact (value_mapTerm ex _ _ _).trans
              (value_congr ex (fun j r => rfl) _)) w t)
    exact ⟨fun ⟨x, hx⟩ => ⟨x, (step x).mp hx⟩,
      fun ⟨x, hx⟩ => ⟨x, (step x).mpr hx⟩⟩

theorem holds_instantiate (ex : Extensional m) {Δ : List Kind}
    (v : Values m.domain Δ) {k : Kind} (s : Term L Δ k)
    (body : Formula L (k :: Δ)) (w : W) (t : Nat) :
    holds m v (instantiateAt s body) w t ↔
      holds m (extend v (value m v s)) body w t :=
  (holds_substFormula ex body (headSubst s) v w t).trans
    (holds_congr ex body (fun j i => by
      cases i with
      | here => rfl
      | there _ => rfl) w t)

theorem holds_wk (ex : Extensional m) {Γ : List Kind} {k₀ : Kind}
    (v : Values m.domain Γ) (x : m.domain k₀) (q : Formula L Γ)
    (w : W) (t : Nat) :
    holds m (extend v x) (wkFormula (k₀ := k₀) q) w t ↔ holds m v q w t :=
  (holds_mapFormula ex q (fun _ i => .there i) (extend v x) w t).trans
    (holds_congr ex q (fun _ _ => rfl) w t)

/-- `Derives` extended with quantifier and equality-substitution rules.
    Its soundness is conditional on model extensionality, carried
    explicitly rather than proved from function extensionality. -/
inductive DerivesQ : (Δ : List Kind) → List (Formula L Δ) →
    Formula L Δ → Prop where
  | lift {Δ : List Kind} {Γ : List (Formula L Δ)} {p : Formula L Δ}
      (d : Derives Γ p) : DerivesQ Δ Γ p
  | allIntro {Δ : List Kind} {Γ : List (Formula L Δ)} {k : Kind}
      {body : Formula L (k :: Δ)}
      (d : DerivesQ (k :: Δ) (Γ.map (wkFormula (k₀ := k))) body) :
      DerivesQ Δ Γ (.all k body)
  | allElim {Δ : List Kind} {Γ : List (Formula L Δ)} {k : Kind}
      {body : Formula L (k :: Δ)}
      (d : DerivesQ Δ Γ (.all k body)) (s : Term L Δ k) :
      DerivesQ Δ Γ (instantiateAt s body)
  | someIntro {Δ : List Kind} {Γ : List (Formula L Δ)} {k : Kind}
      {body : Formula L (k :: Δ)} (s : Term L Δ k)
      (d : DerivesQ Δ Γ (instantiateAt s body)) :
      DerivesQ Δ Γ (.some k body)
  | someElim {Δ : List Kind} {Γ : List (Formula L Δ)} {k : Kind}
      {body : Formula L (k :: Δ)} {q : Formula L Δ}
      (d : DerivesQ Δ Γ (.some k body))
      (e : DerivesQ (k :: Δ) (body :: Γ.map (wkFormula (k₀ := k)))
        (wkFormula (k₀ := k) q)) :
      DerivesQ Δ Γ q
  | eqSubst {Δ : List Kind} {Γ : List (Formula L Δ)} {k : Kind}
      {s t : Term L Δ k} {body : Formula L (k :: Δ)}
      (h : DerivesQ Δ Γ (.equal s t))
      (d : DerivesQ Δ Γ (instantiateAt s body)) :
      DerivesQ Δ Γ (instantiateAt t body)

theorem derivesQ_sound (ex : Extensional m) {Δ : List Kind}
    {Γ : List (Formula L Δ)} {p : Formula L Δ} (d : DerivesQ Δ Γ p) :
    ∀ (v : Values m.domain Δ) (w : W) (t : Nat),
      (∀ h, h ∈ Γ → holds m v h w t) → holds m v p w t := by
  induction d with
  | lift d => intro v w t hs; exact _root_.IPFSLogic.TDFOL.sound d m v w t hs
  | allIntro _ ih =>
    intro v w t hs x
    exact ih (extend v x) w t (fun h e => by
      obtain ⟨q, hq, rfl⟩ := Propositional.mem_map_of e
      exact (holds_wk ex v x q w t).mpr (hs q hq))
  | allElim _ s ih =>
    intro v w t hs
    exact (holds_instantiate ex v s _ w t).mpr (ih v w t hs (value m v s))
  | someIntro s _ ih =>
    intro v w t hs
    exact ⟨value m v s, (holds_instantiate ex v s _ w t).mp (ih v w t hs)⟩
  | someElim _ _ ihd ihe =>
    intro v w t hs
    obtain ⟨x, hx⟩ := ihd v w t hs
    have key := ihe (extend v x) w t (fun h e => by
      cases e with
      | head => exact hx
      | tail _ e2 =>
        obtain ⟨q, hq, rfl⟩ := Propositional.mem_map_of e2
        exact (holds_wk ex v x q w t).mpr (hs q hq))
    exact (holds_wk ex v x _ w t).mp key
  | eqSubst _ _ ihh ihd =>
    intro v w t hs
    have key := (holds_instantiate ex v _ _ w t).mp (ihd v w t hs)
    rw [ihh v w t hs] at key
    exact (holds_instantiate ex v _ _ w t).mpr key

theorem derivesQ_example_all_refl {Δ : List Kind} {k : Kind} :
    DerivesQ Δ ([] : List (Formula L Δ))
      (.all k (.equal (Term.var (k := k) .here) (Term.var (k := k) .here))) :=
  DerivesQ.allIntro
    (DerivesQ.lift (Derives.eqRefl (Term.var (k := k) .here)))

end IPFSLogic.TDFOL
