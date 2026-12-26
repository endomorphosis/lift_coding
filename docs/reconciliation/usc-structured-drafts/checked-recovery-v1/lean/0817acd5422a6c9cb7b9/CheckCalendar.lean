import LegalCalendar.Candidate0000
import LegalCalendar.Candidate0001
import LegalCalendar.Candidate0002
import LegalCalendar.Candidate0003
import LegalCalendar.Candidate0004

open LegalCalendar

theorem calendarReadback0000_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "inspect" [i.constant "archivist"] u) origin) := rfl
#print axioms calendarReadback0000_00

theorem calendarReadback0000_01 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i origin = (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "review" [i.constant "Élan Office", i.constant "records"] u) origin) := rfl
#print axioms calendarReadback0000_01

theorem calendarReadback0001_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = ((i.atom "declared_qualifier" [i.constant "application is complete"] origin ∧ i.atom "declared_qualifier" [i.constant "request is filed"] origin ∧ ¬ (i.atom "declared_qualifier" [i.constant "inspection is pending"] origin ∨ i.atom "declared_qualifier" [i.constant "record is sealed"] origin)) → i.modal "deontic:O" [] (some "explicit-clock:day") (fun start => ∃ u, start ≤ u ∧ u ≤ start + 10 ∧ i.atom "retain" [i.constant "agency", i.constant "dépôt record"] u) origin) := rfl
#print axioms calendarReadback0001_00

theorem calendarReadback0002_00 (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = ((¬ (i.atom "declared_qualifier" [i.constant "facility is closed"] origin)) → i.modal "deontic:F" [] (some "explicit-clock:hour") (fun start => ∀ u, start ≤ u → u ≤ start + 2 → i.atom "retain" [i.constant "agency", i.constant "record"] u) origin) := rfl
#print axioms calendarReadback0002_00
