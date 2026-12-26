import LegalCalendar.Candidate0000

open LegalCalendar

theorem calendarReadback0000_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 741867 ≤ origin) → (i.atom "inspection completed" [] origin ∧ ¬ (i.atom "extension authorized" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "legal_notice_received" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "publish bulletin" [i.constant "Alpha board", i.constant "dispatch"] response) trigger)) := rfl
#print axioms calendarReadback0000_00

theorem calendarReadback0000_01 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 741867 ≤ origin) → (i.atom "application submitted" [] origin ∧ ¬ (i.atom "emergency declared" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "legal_notice_received" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "archive ledger" [i.constant "Zéta agency", i.constant "récord"] response) trigger)) := rfl
#print axioms calendarReadback0000_01
