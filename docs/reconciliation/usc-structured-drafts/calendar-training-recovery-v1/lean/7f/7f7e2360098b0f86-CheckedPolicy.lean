import LegalCalendar
open LegalCalendar

theorem policyHeldout0000Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806487 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "arrival_stamp_authorized" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "affix on receipt" [i.constant "council", i.constant "arrival docket"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0000Detour

theorem policyHeldout0000Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806487 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "arrival_stamp_authorized" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "affix on receipt" [i.constant "council", i.constant "arrival docket"] response) trigger)) := rfl
#print axioms policyHeldout0000Direct

theorem policyHeldout0001Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806884 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "scan_queue_released" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "tabulate" [i.constant "notice counter", i.constant "résumé supplement"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0001Detour

theorem policyHeldout0001Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806884 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "scan_queue_released" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "tabulate" [i.constant "notice counter", i.constant "résumé supplement"] response) trigger)) := rfl
#print axioms policyHeldout0001Direct

theorem policyHeldout0002Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 801631 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "serial_roll_replaced" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "reissue in duplicate" [i.constant "licensing desk", i.constant "replacement coupon"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0002Detour

theorem policyHeldout0002Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 801631 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "serial_roll_replaced" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "reissue in duplicate" [i.constant "licensing desk", i.constant "replacement coupon"] response) trigger)) := rfl
#print axioms policyHeldout0002Direct

theorem policyHeldout0003Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806884 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "scan_queue_released" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "tabulate" [i.constant "notice counter", i.constant "résumé supplement"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0003Detour

theorem policyHeldout0003Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806884 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "scan_queue_released" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "tabulate" [i.constant "notice counter", i.constant "résumé supplement"] response) trigger)) := rfl
#print axioms policyHeldout0003Direct

theorem policyHeldout0004Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 804614 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "outgoing_sleeve_opened" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "relay" [i.constant "café license inspector", i.constant "summary bundle"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0004Detour

theorem policyHeldout0004Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 804614 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "outgoing_sleeve_opened" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "relay" [i.constant "café license inspector", i.constant "summary bundle"] response) trigger)) := rfl
#print axioms policyHeldout0004Direct

theorem policyHeldout0005Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 804614 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "outgoing_sleeve_opened" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "relay electronically" [i.constant "café license inspector", i.constant "summary bundle"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0005Detour

theorem policyHeldout0005Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 804614 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "outgoing_sleeve_opened" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "relay electronically" [i.constant "café license inspector", i.constant "summary bundle"] response) trigger)) := rfl
#print axioms policyHeldout0005Direct

theorem policyHeldout0006Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 801631 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "serial_roll_replaced" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "retain" [i.constant "licensing desk", i.constant "replacement coupon"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0006Detour

theorem policyHeldout0006Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 801631 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "serial_roll_replaced" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "retain" [i.constant "licensing desk", i.constant "replacement coupon"] response) trigger)) := rfl
#print axioms policyHeldout0006Direct

theorem policyHeldout0007Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806487 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "arrival_stamp_authorized" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "affix" [i.constant "council", i.constant "arrival docket"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0007Detour

theorem policyHeldout0007Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806487 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "arrival_stamp_authorized" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "affix" [i.constant "council", i.constant "arrival docket"] response) trigger)) := rfl
#print axioms policyHeldout0007Direct

theorem policyHeldout0008Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 800306 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "quay_slot_reserved" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "dispatch by courier" [i.constant "harbor certification office", i.constant "cargo permit"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0008Detour

theorem policyHeldout0008Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 800306 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "quay_slot_reserved" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "dispatch by courier" [i.constant "harbor certification office", i.constant "cargo permit"] response) trigger)) := rfl
#print axioms policyHeldout0008Direct

theorem policyHeldout0009Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 801767 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mark_index_closed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "endorse" [i.constant "registrar", i.constant "dock folio"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0009Detour

theorem policyHeldout0009Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 801767 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mark_index_closed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "endorse" [i.constant "registrar", i.constant "dock folio"] response) trigger)) := rfl
#print axioms policyHeldout0009Direct

theorem policyHeldout0010Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 801767 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mark_index_closed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "endorse under seal" [i.constant "registrar", i.constant "dock folio"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0010Detour

theorem policyHeldout0010Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 801767 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mark_index_closed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "endorse under seal" [i.constant "registrar", i.constant "dock folio"] response) trigger)) := rfl
#print axioms policyHeldout0010Direct

theorem policyHeldout0011Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 800306 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "quay_slot_reserved" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "dispatch by courier" [i.constant "harbor certification office", i.constant "cargo permit"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0011Detour

theorem policyHeldout0011Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 800306 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "quay_slot_reserved" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "dispatch by courier" [i.constant "harbor certification office", i.constant "cargo permit"] response) trigger)) := rfl
#print axioms policyHeldout0011Direct

theorem policyHeldout0012Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0012.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806884 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "scan_queue_released" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "file" [i.constant "notice counter", i.constant "résumé supplement"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0012Detour

theorem policyHeldout0012Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0012.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806884 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "scan_queue_released" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "file" [i.constant "notice counter", i.constant "résumé supplement"] response) trigger)) := rfl
#print axioms policyHeldout0012Direct

theorem policyHeldout0013Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0013.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806487 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "arrival_stamp_authorized" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "retain" [i.constant "council", i.constant "arrival docket"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0013Detour

theorem policyHeldout0013Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0013.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 806487 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "arrival_stamp_authorized" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "retain" [i.constant "council", i.constant "arrival docket"] response) trigger)) := rfl
#print axioms policyHeldout0013Direct
