import LegalCalendar

open LegalCalendar

theorem authoredReference000 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "a waiver is available"] t ∧ (¬ (i.atom "declared_qualifier" [i.constant "an objection is filed"] t))) → i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "disclose" [i.constant "The Public Examiner", i.constant "sealed summaries"] u) t) := rfl
#print axioms authoredReference000

theorem authoredReference001 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i t = (((¬ (i.atom "declared_qualifier" [i.constant "the period expires"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "Maple Compliance Office", i.constant "payment vouchers"] u) t) := rfl
#print axioms authoredReference001

theorem authoredReference002 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "an audit is open"] t ∧ (¬ (i.atom "declared_qualifier" [i.constant "a notice expires"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "The Intake Clerk", i.constant "service logs"] u) t) := rfl
#print axioms authoredReference002

theorem authoredReference003 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_1 i t = ((i.atom "declared_qualifier" [i.constant "a request is pending"] t ∧ (¬ (i.atom "declared_qualifier" [i.constant "an exhibit is sealed"] t))) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "inspect" [i.constant "Community Records Board", i.constant "transfer sheets"] u) t) := rfl
#print axioms authoredReference003

theorem authoredReference004 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i t = (((¬ (i.atom "declared_qualifier" [i.constant "a petition is approved"] t))) → i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "retain" [i.constant "Terrace Council", i.constant "payment records"] u) t) := rfl
#print axioms authoredReference004

theorem authoredReference005 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_1 i t = (((¬ (i.atom "declared_qualifier" [i.constant "an order is inactive"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "retain" [i.constant "Terrace Council", i.constant "transfer cards"] u) t) := rfl
#print axioms authoredReference005

theorem authoredReference006 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i t = (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "publish" [i.constant "Crescent Review Office", i.constant "inspection bulletins"] u) t) := rfl
#print axioms authoredReference006

theorem authoredReference007 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_1 i t = ((i.atom "declared_qualifier" [i.constant "the docket is open"] t ∧ (¬ (i.atom "declared_qualifier" [i.constant "an appeal is received"] t))) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "retain" [i.constant "Beacon Records Board", i.constant "review worksheets"] u) t) := rfl
#print axioms authoredReference007

theorem authoredReference008 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "a register is available"] t) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "publish" [i.constant "Pine Crossing Panel", i.constant "annual statistics"] u) t) := rfl
#print axioms authoredReference008

theorem authoredReference009 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i t = (i.modal "deontic:F" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 8 ∧ i.atom "submit" [i.constant "The Records Steward", i.constant "audit packets"] u) t) := rfl
#print axioms authoredReference009

theorem authoredReference010 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "a permit is invalid"] t) → i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "disclose" [i.constant "District Review Panel", i.constant "route summaries"] u) t) := rfl
#print axioms authoredReference010

theorem authoredReference011 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_1 i t = (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 6 ∧ i.atom "submit" [i.constant "The Market Registrar", i.constant "signed inventories"] u) t) := rfl
#print axioms authoredReference011

theorem authoredReference012 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i t = (((¬ (i.atom "declared_qualifier" [i.constant "a review is complete"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "East Ridge Secretariat", i.constant "committee minutes"] u) t) := rfl
#print axioms authoredReference012
