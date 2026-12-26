import LegalCalendar
open LegalCalendar

theorem policyHeldout0000Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 822623 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "platform_index_logged" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 11 ∧ i.atom "retain" [i.constant "transit warden", i.constant "fare coupon book"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0000Detour

theorem policyHeldout0000Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 822623 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "platform_index_logged" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 11 ∧ i.atom "retain" [i.constant "transit warden", i.constant "fare coupon book"] response) trigger)) := rfl
#print axioms policyHeldout0000Direct

theorem policyHeldout0001Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "file" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0001Detour

theorem policyHeldout0001Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "file" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) := rfl
#print axioms policyHeldout0001Direct

theorem policyHeldout0002Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 822623 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "platform_index_logged" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 11 ∧ i.atom "retain" [i.constant "transit warden", i.constant "fare coupon book"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0002Detour

theorem policyHeldout0002Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 822623 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "platform_index_logged" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 11 ∧ i.atom "retain" [i.constant "transit warden", i.constant "fare coupon book"] response) trigger)) := rfl
#print axioms policyHeldout0002Direct

theorem policyHeldout0003Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817837 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "nursery_stock_counted" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "relabel" [i.constant "orchard council", i.constant "seed voucher"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0003Detour

theorem policyHeldout0003Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 817837 ≤ origin) → (¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "nursery_stock_counted" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "relabel" [i.constant "orchard council", i.constant "seed voucher"] response) trigger)) := rfl
#print axioms policyHeldout0003Direct

theorem policyHeldout0004Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "file" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0004Detour

theorem policyHeldout0004Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "file" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) := rfl
#print axioms policyHeldout0004Direct

theorem policyHeldout0005Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 825713 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "parish_map_requested" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "publish" [i.constant "registry oversight panel", i.constant "boundary affidavit"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0005Detour

theorem policyHeldout0005Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 825713 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "parish_map_requested" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "publish" [i.constant "registry oversight panel", i.constant "boundary affidavit"] response) trigger)) := rfl
#print axioms policyHeldout0005Direct

theorem policyHeldout0006Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 825713 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "parish_map_requested" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "attest" [i.constant "registry oversight panel", i.constant "boundary affidavit"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0006Detour

theorem policyHeldout0006Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 825713 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "parish_map_requested" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "attest" [i.constant "registry oversight panel", i.constant "boundary affidavit"] response) trigger)) := rfl
#print axioms policyHeldout0006Direct

theorem policyHeldout0007Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "emboss" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0007Detour

theorem policyHeldout0007Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "emboss" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) := rfl
#print axioms policyHeldout0007Direct

theorem policyHeldout0008Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "emboss manually" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0008Detour

theorem policyHeldout0008Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "emboss manually" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) := rfl
#print axioms policyHeldout0008Direct

theorem policyHeldout0009Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 822623 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "platform_index_logged" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 11 ∧ i.atom "paginate" [i.constant "transit warden", i.constant "fare coupon book"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0009Detour

theorem policyHeldout0009Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 822623 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "platform_index_logged" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 11 ∧ i.atom "paginate" [i.constant "transit warden", i.constant "fare coupon book"] response) trigger)) := rfl
#print axioms policyHeldout0009Direct

theorem policyHeldout0010Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 816898 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "gazebo_pitch_confirmed" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "laminate" [i.constant "café market steward", i.constant "vendor credential"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0010Detour

theorem policyHeldout0010Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 816898 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "gazebo_pitch_confirmed" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "laminate" [i.constant "café market steward", i.constant "vendor credential"] response) trigger)) := rfl
#print axioms policyHeldout0010Direct

theorem policyHeldout0011Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 816898 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "gazebo_pitch_confirmed" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "retain" [i.constant "café market steward", i.constant "vendor credential"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0011Detour

theorem policyHeldout0011Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 816898 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "gazebo_pitch_confirmed" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "retain" [i.constant "café market steward", i.constant "vendor credential"] response) trigger)) := rfl
#print axioms policyHeldout0011Direct

theorem policyHeldout0012Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0012.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 825713 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "parish_map_requested" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "publish" [i.constant "registry oversight panel", i.constant "boundary affidavit"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0012Detour

theorem policyHeldout0012Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0012.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 825713 ≤ origin) → (i.atom "requested" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "parish_map_requested" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "publish" [i.constant "registry oversight panel", i.constant "boundary affidavit"] response) trigger)) := rfl
#print axioms policyHeldout0012Direct

theorem policyHeldout0013Detour (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0013.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 816898 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "gazebo_pitch_confirmed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "retain" [i.constant "café market steward", i.constant "vendor credential"] response) trigger)) := by
  have identity (p : Prop) : p = p := by
    exact Eq.refl p
  apply identity
#print axioms policyHeldout0013Detour

theorem policyHeldout0013Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0013.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 816898 ≤ origin) → (i.atom "requested" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "gazebo_pitch_confirmed" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "retain" [i.constant "café market steward", i.constant "vendor credential"] response) trigger)) := rfl
#print axioms policyHeldout0013Direct

theorem wrongModeFixedProofRefuses (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "emboss manually" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) from rfl)
  exact True.intro
#print axioms wrongModeFixedProofRefuses

theorem shortenedActionFixedProofRefuses (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) : True := by
  fail_if_success exact (show LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 814915 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "entrance_ribbon_issued" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "emboss" [i.constant "district admissions clerk", i.constant "visitor placard"] response) trigger)) from rfl)
  exact True.intro
#print axioms shortenedActionFixedProofRefuses
