import LegalCalendar
open LegalCalendar

theorem policyHeldout0000Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 871893 ≤ origin) → (i.atom "kiln doors can latch" [] origin ∧ ¬ (i.atom "vapors may impair curing" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "kiln_stone_weighed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "fire at dawn" [i.constant "ceramics régleuse", i.constant "indigo tile"] response) trigger)) := rfl
#print axioms policyHeldout0000Direct

theorem policyHeldout0001Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 871893 ≤ origin) → (i.atom "kiln doors can latch" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "kiln_stone_weighed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "fire at dawn" [i.constant "ceramics régleuse", i.constant "indigo tile"] response) trigger)) := rfl
#print axioms policyHeldout0001Direct

theorem policyHeldout0002Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 871893 ≤ origin) → (¬ (i.atom "vapors may impair curing" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "kiln_stone_weighed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "fire at dawn" [i.constant "ceramics régleuse", i.constant "indigo tile"] response) trigger)) := rfl
#print axioms policyHeldout0002Direct

theorem policyHeldout0003Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 871893 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "kiln_stone_weighed" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 3 ∧ i.atom "fire at dawn" [i.constant "ceramics régleuse", i.constant "indigo tile"] response) trigger)) := rfl
#print axioms policyHeldout0003Direct

theorem policyHeldout0004Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 876197 ≤ origin) → (i.atom "the groover must not slip" [] origin ∧ ¬ (i.atom "dial tolerances exceed nominal" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mold_blank_inspected" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 10 ∧ i.atom "incise along edges" [i.constant "regional die engraver", i.constant "jasper counter"] response) trigger)) := rfl
#print axioms policyHeldout0004Direct

theorem policyHeldout0005Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0005.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 876197 ≤ origin) → (i.atom "the groover must not slip" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "mold_blank_inspected" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 10 ∧ i.atom "incise along edges" [i.constant "regional die engraver", i.constant "jasper counter"] response) trigger)) := rfl
#print axioms policyHeldout0005Direct

theorem policyHeldout0006Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0006.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 876197 ≤ origin) → (¬ (i.atom "dial tolerances exceed nominal" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "mold_blank_inspected" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 10 ∧ i.atom "incise along edges" [i.constant "regional die engraver", i.constant "jasper counter"] response) trigger)) := rfl
#print axioms policyHeldout0006Direct

theorem policyHeldout0007Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0007.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 876197 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "mold_blank_inspected" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 10 ∧ i.atom "incise along edges" [i.constant "regional die engraver", i.constant "jasper counter"] response) trigger)) := rfl
#print axioms policyHeldout0007Direct

theorem policyHeldout0008Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0008.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 856996 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "brine_marker_recorded" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 1 ∧ i.atom "tag for taring" [i.constant "estuary surveyor", i.constant "pearl buoy"] response) trigger)) := rfl
#print axioms policyHeldout0008Direct

theorem policyHeldout0009Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0009.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 868126 ≤ origin) → (i.atom "the frame may flex" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "yard_glazing_counted" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "polish with chalk" [i.constant "municipal salvage glazier", i.constant "peridot pane"] response) trigger)) := rfl
#print axioms policyHeldout0009Direct

theorem policyHeldout0010Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0010.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 868126 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "yard_glazing_counted" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 9 ∧ i.atom "polish with chalk" [i.constant "municipal salvage glazier", i.constant "peridot pane"] response) trigger)) := rfl
#print axioms policyHeldout0010Direct

theorem policyHeldout0011Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0011.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 865848 ≤ origin) → (i.atom "the sun clears the yard" [] origin ∧ ¬ (i.atom "sudden fog obscures sightlines" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "lattice_filter_seated" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "photograph in raking light" [i.constant "météorologiste", i.constant "pollen lattice"] response) trigger)) := rfl
#print axioms policyHeldout0011Direct

theorem policyHeldout0012Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0012.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 865848 ≤ origin) → (¬ (i.atom "sudden fog obscures sightlines" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "lattice_filter_seated" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "photograph in raking light" [i.constant "météorologiste", i.constant "pollen lattice"] response) trigger)) := rfl
#print axioms policyHeldout0012Direct

theorem policyHeldout0013Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0013.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 865848 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "lattice_filter_seated" [] trigger → i.modal "deontic:P" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "photograph in raking light" [i.constant "météorologiste", i.constant "pollen lattice"] response) trigger)) := rfl
#print axioms policyHeldout0013Direct
