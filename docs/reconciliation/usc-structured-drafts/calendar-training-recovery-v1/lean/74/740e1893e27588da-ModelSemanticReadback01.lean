import LegalCalendar
open LegalCalendar

theorem frozenRule000 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i t = (((¬ (i.atom "declared_qualifier" [i.constant "an authorization expires"] t))) → i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "Palisade Registry", i.constant "delivery logs"] u) t) := rfl
#print axioms frozenRule000

theorem frozenRule001 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i t = (((¬ (i.atom "declared_qualifier" [i.constant "a ballot is approved"] t))) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "Palisade Registry", i.constant "amended notices"] u) t) := rfl
#print axioms frozenRule001
