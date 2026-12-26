import LegalCalendar

open LegalCalendar

theorem matchedPairExceptionsExact (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 829840 ≤ origin) → (i.atom "a signature is required" [] origin ∧ ¬ (i.atom "the term has expired" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "application_indexed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "issue" [i.constant "board", i.constant "order"] response) trigger)) := rfl
#print axioms matchedPairExceptionsExact

theorem matchedPairExceptionsSwapRefused (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 829840 ≤ origin) → (i.atom "a signature is required" [] origin ∧ ¬ (i.atom "a waiver is recorded" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "application_indexed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "issue" [i.constant "board", i.constant "order"] response) trigger)) from rfl)
  exact True.intro
#print axioms matchedPairExceptionsSwapRefused

theorem matchedPairConditionsExact (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_1 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 852933 ≤ origin) → (i.atom "the lock is open" [] origin ∧ ¬ (i.atom "an audit is suspended" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "inspection_logged" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 6 ∧ i.atom "archive" [i.constant "inspector", i.constant "log"] response) trigger)) := rfl
#print axioms matchedPairConditionsExact

theorem matchedPairConditionsSwapRefused (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0001.qualifiedLegalFormula_1 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 852933 ≤ origin) → (i.atom "the entry is sealed" [] origin ∧ ¬ (i.atom "an audit is suspended" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "inspection_logged" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 6 ∧ i.atom "archive" [i.constant "inspector", i.constant "log"] response) trigger)) from rfl)
  exact True.intro
#print axioms matchedPairConditionsSwapRefused
