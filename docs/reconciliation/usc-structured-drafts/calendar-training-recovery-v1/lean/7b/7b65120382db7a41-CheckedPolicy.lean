import LegalCalendar
open LegalCalendar

theorem policyHeldout0000Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 860205 ≤ origin) → (¬ (i.atom "a gust dislodges counters" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "ribbon_consignment_acknowledged" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "weigh under seal" [i.constant "freight calibration clerk", i.constant "linen ribbon spool"] response) trigger)) := rfl
#print axioms policyHeldout0000Direct

theorem policyHeldout0001Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 860205 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "ribbon_consignment_acknowledged" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 8 ∧ i.atom "weigh under seal" [i.constant "freight calibration clerk", i.constant "linen ribbon spool"] response) trigger)) := rfl
#print axioms policyHeldout0001Direct

theorem policyHeldout0002Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0002.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 858613 ≤ origin) → (i.atom "retorts reach working pressure" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "inlay_sketch_received" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "etch serial" [i.constant "tinsmith", i.constant "saffron kettle"] response) trigger)) := rfl
#print axioms policyHeldout0002Direct

theorem policyHeldout0003Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0003.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 858613 ≤ origin) → (¬ (i.atom "seam patina flakes" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "inlay_sketch_received" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "etch serial" [i.constant "tinsmith", i.constant "saffron kettle"] response) trigger)) := rfl
#print axioms policyHeldout0003Direct

theorem policyHeldout0004Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0004.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 858613 ≤ origin) → ∀ trigger, origin ≤ trigger → i.atom "inlay_sketch_received" [] trigger → i.modal "deontic:O" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 5 ∧ i.atom "etch serial" [i.constant "tinsmith", i.constant "saffron kettle"] response) trigger)) := rfl
#print axioms policyHeldout0004Direct
