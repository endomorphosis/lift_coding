import LegalCalendar
open LegalCalendar

theorem policyHeldout0000Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 816376 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "quay_terminal_connected" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "calibrate online" [i.constant "weigher", i.constant "grain balance"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0000Detour

theorem policyHeldout0000Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 816376 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "quay_terminal_connected" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "calibrate online" [i.constant "weigher", i.constant "grain balance"] response) trigger)) := rfl
#print axioms policyHeldout0000Direct

theorem policyHeldout0001Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817146 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "pattern_scroll_approved" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "emboss manually" [i.constant "guild embroiderer", i.constant "canopy emblem"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0001Detour

theorem policyHeldout0001Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817146 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "pattern_scroll_approved" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "emboss manually" [i.constant "guild embroiderer", i.constant "canopy emblem"] response) trigger)) := rfl
#print axioms policyHeldout0001Direct

theorem policyHeldout0002Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817837 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "galley_tray_sorted" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "paginate in triplicate" [i.constant "typesetter", i.constant "trial pamphlet"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0002Detour

theorem policyHeldout0002Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817837 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "galley_tray_sorted" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "paginate in triplicate" [i.constant "typesetter", i.constant "trial pamphlet"] response) trigger)) := rfl
#print axioms policyHeldout0002Direct

theorem policyHeldout0003Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817146 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "pattern_scroll_approved" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "emboss manually" [i.constant "embroiderer", i.constant "canopy emblem"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0003Detour

theorem policyHeldout0003Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817146 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "pattern_scroll_approved" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "emboss manually" [i.constant "embroiderer", i.constant "canopy emblem"] response) trigger)) := rfl
#print axioms policyHeldout0003Direct

theorem policyHeldout0004Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "chart_case_opened" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "redraw" [i.constant "géomètre", i.constant "estuary plates"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0004Detour

theorem policyHeldout0004Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "chart_case_opened" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "redraw" [i.constant "géomètre", i.constant "estuary plates"] response) trigger)) := rfl
#print axioms policyHeldout0004Direct

theorem policyHeldout0005Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817837 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "galley_tray_sorted" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "paginate in triplicate" [i.constant "typesetter", i.constant "trial pamphlet"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0005Detour

theorem policyHeldout0005Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817837 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "galley_tray_sorted" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "paginate in triplicate" [i.constant "typesetter", i.constant "trial pamphlet"] response) trigger)) := rfl
#print axioms policyHeldout0005Direct

theorem policyHeldout0006Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 820178 ≤ origin) → (i.atom "authorized" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "sluice_lever_marked" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "docket under lamplight" [i.constant "gatekeeper", i.constant "ceramic tally"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0006Detour

theorem policyHeldout0006Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 820178 ≤ origin) → (i.atom "authorized" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "sluice_lever_marked" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "docket under lamplight" [i.constant "gatekeeper", i.constant "ceramic tally"] response) trigger)) := rfl
#print axioms policyHeldout0006Direct

theorem policyHeldout0007Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817146 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "pattern_scroll_approved" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "emboss manually" [i.constant "guild embroiderer", i.constant "canopy emblem"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0007Detour

theorem policyHeldout0007Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817146 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "pattern_scroll_approved" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "emboss manually" [i.constant "guild embroiderer", i.constant "canopy emblem"] response) trigger)) := rfl
#print axioms policyHeldout0007Direct
