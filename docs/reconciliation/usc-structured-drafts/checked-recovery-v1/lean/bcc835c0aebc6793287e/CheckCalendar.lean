import LegalCalendar.Candidate0000
import LegalCalendar.Candidate0001
import LegalCalendar.Candidate0002

open LegalCalendar

theorem calendarReadback0000_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 730179 ≤ origin) → (i.atom "application_submitted" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "retain" [i.constant "agency", i.constant "récord"] response) trigger)) := rfl
#print axioms calendarReadback0000_00

theorem calendarReadback0002_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 730179 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "retain" [i.constant "agency", i.constant "record"] response) trigger)) := rfl
#print axioms calendarReadback0002_00

theorem calendarReadback0002_01 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_1 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 730180 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "report_filed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "retain" [i.constant "zeta", i.constant "record"] response) trigger)) := rfl
#print axioms calendarReadback0002_01
