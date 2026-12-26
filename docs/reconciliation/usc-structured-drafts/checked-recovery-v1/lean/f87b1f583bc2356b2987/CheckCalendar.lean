import LegalCalendar.Candidate0000

open LegalCalendar

theorem calendarReadback0000_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = ((¬ (i.atom "declared_qualifier" [i.constant "the ink is dry"] origin)) → i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "circulate" [i.constant "Reed Custodian", i.constant "the chart"] u) origin) := rfl
#print axioms calendarReadback0000_00

theorem calendarReadback0000_01 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i origin = ((i.atom "declared_qualifier" [i.constant "the seal is intact"] origin) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "hand over" [i.constant "Thread Warden", i.constant "the spool"] u) origin) := rfl
#print axioms calendarReadback0000_01
