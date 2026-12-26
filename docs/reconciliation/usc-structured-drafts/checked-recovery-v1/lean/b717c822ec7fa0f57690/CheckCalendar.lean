import LegalCalendar.Candidate0000

open LegalCalendar

theorem calendarReadback0000_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = ((i.atom "declared_qualifier" [i.constant "the notice is sealed"] origin ∧ ¬ (i.atom "declared_qualifier" [i.constant "the chamber is closed"] origin)) → i.modal "deontic:O" [] (some "explicit-clock:day") (fun start => ∃ u, start ≤ u ∧ u ≤ start + 2 ∧ i.atom "retain" [i.constant "Agency", i.constant "records"] u) origin) := rfl
#print axioms calendarReadback0000_00

theorem calendarReadback0000_01 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i origin = ((i.atom "declared_qualifier" [i.constant "the file is valid"] origin ∧ ¬ (i.atom "declared_qualifier" [i.constant "the office is closed"] origin)) → i.modal "deontic:O" [] (some "explicit-clock:day") (fun start => ∃ u, start ≤ u ∧ u ≤ start + 1 ∧ i.atom "file" [i.constant "Board", i.constant "notices"] u) origin) := rfl
#print axioms calendarReadback0000_01
