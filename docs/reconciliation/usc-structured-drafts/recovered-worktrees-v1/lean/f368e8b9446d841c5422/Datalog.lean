/- Positive Datalog after finite grounding. A round reads a single database snapshot.
   The fuel bound limits work. A negative result is definitive only after closure. -/
namespace LegalLogic.Datalog

structure Rule (A : Type) where
  head : A
  body : List A

variable {A : Type}

def Model (program : List (Rule A)) (p : A → Prop) :=
  ∀ r, r ∈ program → (∀ x, x ∈ r.body → p x) → p r.head

def Entails (program : List (Rule A)) (x : A) :=
  ∀ p, Model program p → p x

theorem least_model (program : List (Rule A)) : Model program (Entails program) :=
  fun r hr body p model => model r hr (fun x hx => body x hx p model)

theorem least (program : List (Rule A)) (p : A → Prop) (model : Model program p)
    (x : A) (h : Entails program x) : p x := h p model

variable [DecidableEq A]


/-- Build membership evidence directly. No appeal to the Boolean equality
    instance from an external interpretation is needed. -/
def membership (x : A) : (db : List A) → Decidable (x ∈ db)
  | [] => .isFalse (fun h => nomatch h)
  | a :: tail =>
    match decEq x a with
    | .isTrue eq => .isTrue (by cases eq; exact .head _)
    | .isFalse ne =>
      match membership x tail with
      | .isTrue yes => .isTrue (.tail _ yes)
      | .isFalse no => .isFalse (by
          intro h
          cases h with
          | head => exact ne rfl
          | tail _ h => exact no h)

local instance (priority := high) memInst (x : A) (db : List A) : Decidable (x ∈ db) :=
  membership x db

def ready (db : List A) : List A → Bool
  | [] => true
  | x :: xs => if x ∈ db then ready db xs else false

theorem ready_members (db xs : List A) (h : ready db xs = true) :
    ∀ x, x ∈ xs → x ∈ db := by
  induction xs with
  | nil => intro x hx; cases hx
  | cons a tail ih =>
    change (if a ∈ db then ready db tail else false) = true at h
    split at h
    · rename_i present
      intro x hx
      cases hx with
      | head => exact present
      | tail _ rest => exact ih h x rest
    · contradiction

def scan (db : List A) : List (Rule A) → List A → List A
  | [], acc => acc
  | r :: rest, acc =>
    if ready db r.body = true then
      if r.head ∈ acc then scan db rest acc else scan db rest (r.head :: acc)
    else scan db rest acc

def compute (program : List (Rule A)) : Nat → List A
  | 0 => []
  | n+1 => let db := compute program n; scan db program db

def Sound (program : List (Rule A)) (db : List A) :=
  ∀ x, x ∈ db → Entails program x

theorem scan_sound (program : List (Rule A)) (db acc : List A)
    (todo : List (Rule A)) (subset : ∀ r, r ∈ todo → r ∈ program)
    (read : Sound program db) (good : Sound program acc) :
    Sound program (scan db todo acc) := by
  induction todo generalizing acc with
  | nil => exact good
  | cons r rest ih =>
    have smaller := fun x (hx : x ∈ rest) => subset x (.tail _ hx)
    unfold scan
    split
    · rename_i sat
      split
      · exact ih _ smaller good
      · apply ih _ smaller
        intro x hx
        cases hx with
        | head => exact least_model program r (subset r (.head _))
                    (fun y hy => read y (ready_members db r.body sat y hy))
        | tail _ prior => exact good _ prior
    · exact ih _ smaller good

theorem compute_sound (program : List (Rule A)) (n : Nat) : Sound program (compute program n) := by
  induction n with
  | zero => intro x hx; cases hx
  | succ n ih => exact scan_sound program _ _ program (fun _ h => h) ih ih

def closed (db : List A) : List (Rule A) → Bool
  | [] => true
  | r :: rs =>
    if ready db r.body = true then
      if r.head ∈ db then closed db rs else false
    else closed db rs

theorem mem_ready (db xs : List A) (h : ∀ x, x ∈ xs → x ∈ db) : ready db xs = true := by
  induction xs with
  | nil => rfl
  | cons a tail ih =>
    unfold ready
    split
    · exact ih (fun x hx => h x (.tail _ hx))
    · rename_i no
      exact (no (h _ (.head _))).elim

theorem closed_model (program : List (Rule A)) (db : List A) (ok : closed db program = true) :
    Model program (fun x => x ∈ db) := by
  induction program with
  | nil => intro r hr; cases hr
  | cons r rest ih =>
    have head : ready db r.body = true → r.head ∈ db := by
      intro sat
      unfold closed at ok
      split at ok
      · split at ok
        · assumption
        · contradiction
      · contradiction
    have tail : closed db rest = true := by
      unfold closed at ok
      split at ok
      · split at ok
        · exact ok
        · contradiction
      · exact ok
    intro a ha body
    cases ha with
    | head => exact head (mem_ready _ _ body)
    | tail _ hr => exact ih tail _ hr body

theorem exact_if_closed (program : List (Rule A)) (n : Nat)
    (ok : closed (compute program n) program = true) (a : A) :
    a ∈ compute program n ↔ Entails program a :=
  ⟨compute_sound program n a, fun h => h _ (closed_model program _ ok)⟩

def exampleProgram : List (Rule Nat) :=
  [⟨1, []⟩, ⟨2, [1]⟩, ⟨3, [1,2]⟩, ⟨4, [5]⟩, ⟨5, [4]⟩]

theorem unfinished_is_unknown :
    closed (compute exampleProgram 2) exampleProgram = false ∧
    3 ∉ compute exampleProgram 2 ∧ Entails exampleProgram 3 :=
  ⟨by decide, by decide, compute_sound exampleProgram 3 3 (by decide)⟩

theorem no_self_support : ¬ Entails exampleProgram 4 :=
  fun h => (by decide : 4 ∉ compute exampleProgram 3)
    ((exact_if_closed exampleProgram 3 (by decide) 4).mpr h)

end LegalLogic.Datalog
