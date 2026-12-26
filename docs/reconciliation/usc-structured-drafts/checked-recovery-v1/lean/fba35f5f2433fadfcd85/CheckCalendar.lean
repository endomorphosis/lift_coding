import LegalCalendar.Candidate0000
import LegalCalendar.Candidate0001

open LegalCalendar

theorem calendarReadback0000_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (i.modal "deontic:O" [] (some "explicit-clock:day") (fun start => ∃ u, start ≤ u ∧ u ≤ start + 1 ∧ i.atom "retain" [i.constant "Agency", i.constant "records"] u) origin) := rfl
#print axioms calendarReadback0000_00

theorem calendarReadback0001_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (i.modal "deontic:O" [] (some "explicit-clock:day") (fun start => ∃ u, start ≤ u ∧ u ≤ start + 1 ∧ i.atom "retain" [i.constant "A", i.constant "records"] u) origin) := rfl
#print axioms calendarReadback0001_00
