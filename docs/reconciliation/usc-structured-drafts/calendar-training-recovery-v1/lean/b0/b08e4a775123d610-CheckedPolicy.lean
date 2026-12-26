import LegalCalendar
open LegalCalendar

theorem policyHeldout0000Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "seal" [i.constant "warden", i.constant "locker"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0000Detour

theorem policyHeldout0000Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "seal" [i.constant "warden", i.constant "locker"] response) trigger)) := rfl
#print axioms policyHeldout0000Direct

theorem policyHeldout0001Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 785645 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "docket_number_reserved" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "annotate_copy" [i.constant "records_custodian", i.constant "intake_summary"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0001Detour

theorem policyHeldout0001Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 785645 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "docket_number_reserved" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "annotate_copy" [i.constant "records_custodian", i.constant "intake_summary"] response) trigger)) := rfl
#print axioms policyHeldout0001Direct

theorem policyHeldout0002Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 782775 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "initial_intake_signed" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "retain" [i.constant "office", i.constant "record"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0002Detour

theorem policyHeldout0002Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 782775 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "initial_intake_signed" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "retain" [i.constant "office", i.constant "record"] response) trigger)) := rfl
#print axioms policyHeldout0002Direct

theorem policyHeldout0003Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 784235 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "corridor_reopened" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 6 ∧ i.atom "file" [i.constant "board", i.constant "record"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0003Detour

theorem policyHeldout0003Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 784235 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "corridor_reopened" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 6 ∧ i.atom "file" [i.constant "board", i.constant "record"] response) trigger)) := rfl
#print axioms policyHeldout0003Direct

theorem policyHeldout0004Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "publish" [i.constant "agency", i.constant "record"] response) trigger)) := rfl
#print axioms policyHeldout0004Direct

theorem policyHeldout0005Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "seal" [i.constant "warden", i.constant "locker"] response) trigger)) := rfl
#print axioms policyHeldout0005Direct

theorem policyHeldout0006Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 785645 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "docket_number_reserved" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "annotate_copy" [i.constant "records_custodian", i.constant "intake_summary"] response) trigger)) := rfl
#print axioms policyHeldout0006Direct

theorem policyHeldout0007Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "publish" [i.constant "agency", i.constant "record"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0007Detour

theorem policyHeldout0007Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "publish" [i.constant "agency", i.constant "record"] response) trigger)) := rfl
#print axioms policyHeldout0007Direct

theorem policyHeldout0008Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "seal" [i.constant "warden", i.constant "locker"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0008Detour

theorem policyHeldout0008Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "seal" [i.constant "warden", i.constant "locker"] response) trigger)) := rfl
#print axioms policyHeldout0008Direct

theorem policyHeldout0009Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781725 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "tram_arrived" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "retain" [i.constant "agency", i.constant "notice"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0009Detour

theorem policyHeldout0009Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781725 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "tram_arrived" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "retain" [i.constant "agency", i.constant "notice"] response) trigger)) := rfl
#print axioms policyHeldout0009Direct

theorem policyHeldout0010Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 784143 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "estimate_sealed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "crosscheck_entry" [i.constant "docket_marshal", i.constant "routing_table"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0010Detour

theorem policyHeldout0010Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 784143 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "estimate_sealed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "crosscheck_entry" [i.constant "docket_marshal", i.constant "routing_table"] response) trigger)) := rfl
#print axioms policyHeldout0010Direct

theorem policyHeldout0011Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 782775 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "initial_intake_signed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "retain" [i.constant "office", i.constant "record"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0011Detour

theorem policyHeldout0011Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 782775 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "initial_intake_signed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "retain" [i.constant "office", i.constant "record"] response) trigger)) := rfl
#print axioms policyHeldout0011Direct

theorem shortProofRoleSwapRefused (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "seal" [i.constant "locker", i.constant "warden"] response) trigger)) from
    rfl)
  exact True.intro
#print axioms shortProofRoleSwapRefused

theorem shortProofModeSwapRefused (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 781313 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "binder_unlocked" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "seal" [i.constant "warden", i.constant "locker"] response) trigger)) from
    rfl)
  exact True.intro
#print axioms shortProofModeSwapRefused
