import LegalCalendar.Candidate0000

open LegalCalendar

theorem calendarReadback0000_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = ((i.atom "declared_qualifier" [i.constant "the register is open"] origin) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "admit" [i.constant "Café Board", i.constant "a claim"] u) origin) := rfl
#print axioms calendarReadback0000_00

theorem calendarReadback0000_01 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i origin = ((i.atom "declared_qualifier" [i.constant "the register is open"] origin) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "admit a claim" [i.constant "Café Board"] u) origin) := rfl
#print axioms calendarReadback0000_01
