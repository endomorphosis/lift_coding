import LegalCalendar

open LegalCalendar

theorem authoredReference000 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "a review is complete"] t) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "East Ridge Secretariat", i.constant "committee minutes"] u) t) := rfl
#print axioms authoredReference000

theorem authoredReference001 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i t = (((¬ (i.atom "declared_qualifier" [i.constant "a docket is sealed"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "publish" [i.constant "The Town Archivist", i.constant "quarterly abstracts"] u) t) := rfl
#print axioms authoredReference001

theorem authoredReference002 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_1 i t = ((i.atom "declared_qualifier" [i.constant "an application is filed"] t) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "retain" [i.constant "Harbor Permit Office", i.constant "inspection receipts"] u) t) := rfl
#print axioms authoredReference002

theorem authoredReference003 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "a register is available"] t) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "publish" [i.constant "Pine Crossing Panel", i.constant "annual statistics"] u) t) := rfl
#print axioms authoredReference003

theorem authoredReference004 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i t = (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "inspect" [i.constant "The Supply Inspector", i.constant "shipment seals"] u) t) := rfl
#print axioms authoredReference004

theorem authoredReference005 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i t = (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 4 ∧ i.atom "inspect" [i.constant "The Licensing Officer", i.constant "storage manifests"] u) t) := rfl
#print axioms authoredReference005

theorem authoredReference006 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_1 i t = (i.modal "deontic:P" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ i.atom "submit" [i.constant "Claremont Desk", i.constant "status reports"] u) t) := rfl
#print axioms authoredReference006

theorem authoredReference007 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i t = (((¬ (i.atom "declared_qualifier" [i.constant "an order is inactive"] t))) → i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "retain" [i.constant "Terrace Council", i.constant "payment records"] u) t) := rfl
#print axioms authoredReference007

theorem authoredReference008 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_1 i t = (((¬ (i.atom "declared_qualifier" [i.constant "a petition is approved"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "retain" [i.constant "Terrace Council", i.constant "transfer cards"] u) t) := rfl
#print axioms authoredReference008

theorem authoredReference009 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i t = (i.modal "deontic:F" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 3 ∧ i.atom "submit" [i.constant "The Records Steward", i.constant "audit packets"] u) t) := rfl
#print axioms authoredReference009

theorem authoredReference010 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "the license expires"] t) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "publish" [i.constant "Lantern Bureau", i.constant "filing schedules"] u) t) := rfl
#print axioms authoredReference010

theorem authoredReference011 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_1 i t = ((i.atom "declared_qualifier" [i.constant "a vote occurs"] t) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "Cobalt Registry", i.constant "assessment forms"] u) t) := rfl
#print axioms authoredReference011
