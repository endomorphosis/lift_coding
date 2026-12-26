import LegalCalendar
open LegalCalendar

theorem frozenRule000 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i t = (i.modal "deontic:F" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ i.atom "publish" [i.constant "The Exhibition Clerk", i.constant "donation schedules"] u) t) := rfl
#print axioms frozenRule000

theorem alteredAuthoredModalityRefused (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i t = (i.modal "deontic:P" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ i.atom "publish" [i.constant "The Exhibition Clerk", i.constant "donation schedules"] u) t) from rfl)
  exact True.intro
#print axioms alteredAuthoredModalityRefused

theorem frozenRule002 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0000.qualifiedLegalFormula_1 i t = (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 7 ∧ i.atom "inspect" [i.constant "Élan Office", i.constant "expense sheets"] u) t) from rfl)
  exact True.intro
#print axioms frozenRule002

theorem frozenRule003 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i t = (((¬ (i.atom "declared_qualifier" [i.constant "an invoice is valid"] t))) → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "inspect" [i.constant "The Lookout Examiner", i.constant "return receipts"] u) t) from rfl)
  exact True.intro
#print axioms frozenRule003

theorem frozenRule004 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i t = (((¬ (i.atom "declared_qualifier" [i.constant "an authorization expires"] t))) → i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "Palisade Registry", i.constant "delivery logs"] u) t) := rfl
#print axioms frozenRule004

theorem frozenRule005 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0002.qualifiedLegalFormula_1 i t = (((¬ (i.atom "declared_qualifier" [i.constant "a ballot is approved"] t))) → i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "archive" [i.constant "Palisade Registry", i.constant "amended notices"] u) t) from rfl)
  exact True.intro
#print axioms frozenRule005

theorem frozenRule006 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i t = (i.modal "deontic:F" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 7 ∧ i.atom "publish" [i.constant "The Exhibition Clerk", i.constant "donation schedules"] u) t) from rfl)
  exact True.intro
#print axioms frozenRule006

theorem frozenRule007 (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0003.qualifiedLegalFormula_1 i t = (i.modal "deontic:O" [] (some "explicit-clock:day") (fun origin => ∃ u, origin ≤ u ∧ u ≤ origin + 1 ∧ i.atom "inspect" [i.constant "Élan Office", i.constant "expense sheets"] u) t) from rfl)
  exact True.intro
#print axioms frozenRule007
