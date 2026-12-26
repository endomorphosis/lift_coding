import LegalCalendar
open LegalCalendar

theorem policyHeldout0000Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 830986 ≤ origin) → (i.atom "cargo will not move" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mooring_bell_registered" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "reappraise" [i.constant "harbor dispute assessor", i.constant "timber claim"] response) trigger)) := rfl
#print axioms policyHeldout0000Direct

theorem policyHeldout0001Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 830986 ≤ origin) → (i.atom "cargo will not move" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mooring_bell_registered" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "reappraise" [i.constant "harbor dispute assessor", i.constant "timber claim"] response) trigger)) := rfl
#print axioms policyHeldout0001Direct

theorem policyHeldout0002Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 832447 ≤ origin) → (¬ (i.atom "visitors will not enter" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "crucible_stamp_logged" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "grade by assay" [i.constant "union foundry metallurgist", i.constant "nickel sample"] response) trigger)) := rfl
#print axioms policyHeldout0002Direct

theorem policyHeldout0003Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 830986 ≤ origin) → (i.atom "cargo must not move" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mooring_bell_registered" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "reappraise" [i.constant "harbor dispute assessor", i.constant "timber claim"] response) trigger)) := rfl
#print axioms policyHeldout0003Direct

theorem policyHeldout0004Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 826603 ≤ origin) → (i.atom "inspectors can reconvene" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "brass_seal_recovered" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "annotate" [i.constant "watchmaker", i.constant "shipment folio"] response) trigger)) := rfl
#print axioms policyHeldout0004Direct

theorem policyHeldout0005Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 828064 ≤ origin) → (i.atom "dockworkers all assent" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "rope_basket_delivered" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "recount manually" [i.constant "tallyman", i.constant "burlap cargo"] response) trigger)) := rfl
#print axioms policyHeldout0005Direct

theorem policyHeldout0006Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 829916 ≤ origin) → (i.atom "authorized" [] origin ∧ ¬ (i.atom "ballots must remain sealed" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "sunken_stair_cleared" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 2 ∧ i.atom "countersign promptly" [i.constant "district notary", i.constant "ward petition"] response) trigger)) := rfl
#print axioms policyHeldout0006Direct

theorem policyHeldout0007Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 832447 ≤ origin) → (¬ (i.atom "visitors must not enter" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "crucible_stamp_logged" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "grade by assay" [i.constant "union foundry metallurgist", i.constant "nickel sample"] response) trigger)) := rfl
#print axioms policyHeldout0007Direct

theorem policyHeldout0008Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 832447 ≤ origin) → (¬ (i.atom "visitors will not enter" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "crucible_stamp_logged" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "grade by assay" [i.constant "union foundry metallurgist", i.constant "nickel sample"] response) trigger)) := rfl
#print axioms policyHeldout0008Direct

theorem policyHeldout0009Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 827103 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "quarry_pulley_tested" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "engrave for May" [i.constant "carver", i.constant "granite marker"] response) trigger)) := rfl
#print axioms policyHeldout0009Direct

theorem policyHeldout0010Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 828064 ≤ origin) → (i.atom "dockworkers all assent" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "rope_basket_delivered" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "recount manually" [i.constant "tallyman", i.constant "burlap cargo"] response) trigger)) := rfl
#print axioms policyHeldout0010Direct

theorem policyHeldout0011Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 830986 ≤ origin) → (i.atom "cargo must not move" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mooring_bell_registered" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "reappraise" [i.constant "harbor dispute assessor", i.constant "timber claim"] response) trigger)) := rfl
#print axioms policyHeldout0011Direct

theorem policyHeldout0012Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0012.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 830986 ≤ origin) → (i.atom "cargo will not move" [] origin ∧ ¬ (i.atom "emergency" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mooring_bell_registered" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "reappraise" [i.constant "harbor dispute assessor", i.constant "timber claim"] response) trigger)) := rfl
#print axioms policyHeldout0012Direct

theorem policyHeldout0013Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0013.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 832447 ≤ origin) → (¬ (i.atom "visitors must not enter" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "crucible_stamp_logged" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "grade by assay" [i.constant "union foundry metallurgist", i.constant "nickel sample"] response) trigger)) := rfl
#print axioms policyHeldout0013Direct
