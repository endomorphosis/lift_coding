import LegalCalendar

open LegalCalendar

theorem erased_exception_correct_rule_matches (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i t = (¬ i.atom "declared_qualifier" [i.constant "a permit expires"] t → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "file" [i.constant "The Board", i.constant "reports"] u) t) := rfl
#print axioms erased_exception_correct_rule_matches

theorem erased_condition_correct_rule_matches (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i t = (i.atom "declared_qualifier" [i.constant "a permit is active"] t → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "file" [i.constant "the Board", i.constant "reports"] u) t) := rfl
#print axioms erased_condition_correct_rule_matches

theorem permission_to_obligation_correct_rule_matches (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i t = (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "file" [i.constant "The Board", i.constant "reports"] u) t) := rfl
#print axioms permission_to_obligation_correct_rule_matches

theorem erased_condition_wrong_rule_refused (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i t = (i.atom "declared_qualifier" [i.constant "a permit is active"] t → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "file" [i.constant "the Board", i.constant "reports"] u) t) from rfl)
  exact True.intro
#print axioms erased_condition_wrong_rule_refused

theorem erased_exception_wrong_rule_refused (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i t = (¬ i.atom "declared_qualifier" [i.constant "a permit expires"] t → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "file" [i.constant "The Board", i.constant "reports"] u) t) from rfl)
  exact True.intro
#print axioms erased_exception_wrong_rule_refused

theorem reassigned_exception_wrong_rule_refused (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i t = (¬ i.atom "declared_qualifier" [i.constant "a permit expires"] t → i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun u => i.atom "file" [i.constant "The Board", i.constant "reports"] u) t) from rfl)
  exact True.intro
#print axioms reassigned_exception_wrong_rule_refused

theorem permission_to_obligation_wrong_rule_refused (Entity Agent : Type) (i : Interpretation Entity Agent) (t : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i t = (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun u => i.atom "file" [i.constant "The Board", i.constant "reports"] u) t) from rfl)
  exact True.intro
#print axioms permission_to_obligation_wrong_rule_refused
