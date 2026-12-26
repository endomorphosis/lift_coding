import LegalCalendar

open LegalCalendar

theorem authoredReference000 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "the docket is open"] t ∧ (¬ (i.atom "declared_qualifier" [i.constant "an appeal is received"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "retain" [i.constant "Beacon Records Board", i.constant "review worksheets"] u) t) := rfl
#print axioms authoredReference000

theorem authoredReferenceWaiverOmissionRefused (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "the docket is open"] t) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "retain" [i.constant "Beacon Records Board", i.constant "review worksheets"] u) t) from rfl)
  exact True.intro
#print axioms authoredReferenceWaiverOmissionRefused

theorem authoredReference002 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i t = (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "publish" [i.constant "Crescent Review Office", i.constant "inspection bulletins"] u) t) := rfl
#print axioms authoredReference002

theorem authoredReference003 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i t = (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "inspect" [i.constant "The Supply Inspector", i.constant "shipment seals"] u) t) := rfl
#print axioms authoredReference003

theorem authoredReference004 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "an application is filed"] t) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "retain" [i.constant "Harbor Permit Office", i.constant "inspection receipts"] u) t) := rfl
#print axioms authoredReference004

theorem authoredReference005 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_1 i t = (((¬ (i.atom "declared_qualifier" [i.constant "a docket is sealed"] t))) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "publish" [i.constant "The Town Archivist", i.constant "quarterly abstracts"] u) t) := rfl
#print axioms authoredReference005

theorem authoredReference006 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i t = (i.modal "deontic:F" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 6 ∧ i.atom "submit" [i.constant "The Market Registrar", i.constant "signed inventories"] u) t) := rfl
#print axioms authoredReference006

theorem authoredReference007 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_1 i t = ((i.atom "declared_qualifier" [i.constant "a permit is invalid"] t) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "disclose" [i.constant "District Review Panel", i.constant "route summaries"] u) t) := rfl
#print axioms authoredReference007

theorem authoredReference008 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "a waiver is available"] t ∧ (¬ (i.atom "declared_qualifier" [i.constant "the period expires"] t))) → i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "disclose" [i.constant "The Public Examiner", i.constant "sealed summaries"] u) t) := rfl
#print axioms authoredReference008

theorem authoredReference009 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_1 i t = (((¬ (i.atom "declared_qualifier" [i.constant "an objection is filed"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "Maple Compliance Office", i.constant "payment vouchers"] u) t) := rfl
#print axioms authoredReference009

theorem authoredReference010 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "an audit is open"] t ∧ (¬ (i.atom "declared_qualifier" [i.constant "an exhibit is sealed"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "The Intake Clerk", i.constant "service logs"] u) t) := rfl
#print axioms authoredReference010

theorem authoredReference011 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_1 i t = ((i.atom "declared_qualifier" [i.constant "a request is pending"] t ∧ (¬ (i.atom "declared_qualifier" [i.constant "a notice expires"] t))) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "inspect" [i.constant "Community Records Board", i.constant "transfer sheets"] u) t) := rfl
#print axioms authoredReference011

theorem authoredReference012 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i t = ((i.atom "declared_qualifier" [i.constant "a vote occurs"] t) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "publish" [i.constant "Lantern Bureau", i.constant "filing schedules"] u) t) := rfl
#print axioms authoredReference012

theorem authoredReference013 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_1 i t = ((i.atom "declared_qualifier" [i.constant "the license expires"] t) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "Cobalt Registry", i.constant "assessment forms"] u) t) := rfl
#print axioms authoredReference013

theorem authoredReference014 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i t = (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ i.atom "inspect" [i.constant "The Licensing Officer", i.constant "storage manifests"] u) t) := rfl
#print axioms authoredReference014

theorem authoredReference015 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_1 i t = (i.modal "deontic:P" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 4 ∧ i.atom "submit" [i.constant "Claremont Desk", i.constant "status reports"] u) t) := rfl
#print axioms authoredReference015
