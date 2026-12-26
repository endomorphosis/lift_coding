import LegalCalendar.Candidate0000

open LegalCalendar

theorem calendarReadback0000_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 730179 ≤ origin) → (i.atom "records must agree" [] origin ∧ ¬ (i.atom "clerk may postpone" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "notice_received" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "retain" [i.constant "Café agency", i.constant "records must agree"] response) trigger)) := rfl
#print axioms calendarReadback0000_00
