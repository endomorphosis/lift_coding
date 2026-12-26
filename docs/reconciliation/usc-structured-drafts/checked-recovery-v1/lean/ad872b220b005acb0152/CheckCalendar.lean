import LegalCalendar.Candidate0000

open LegalCalendar

theorem calendarReadback0000_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "print" [i.constant "Quenvar Registry", i.constant "NORTH—only if OPEN"] u) origin) := rfl
#print axioms calendarReadback0000_00
