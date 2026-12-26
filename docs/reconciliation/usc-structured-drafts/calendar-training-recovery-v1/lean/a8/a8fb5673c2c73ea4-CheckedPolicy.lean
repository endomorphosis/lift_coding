import LegalCalendar
open LegalCalendar

theorem policyHeldout0000Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0000.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 827103 ≤ origin) → (¬ (i.atom "outage" [] origin)) → ∀ trigger, origin ≤ trigger → i.atom "quarry_pulley_tested" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 4 ∧ i.atom "engrave for June" [i.constant "carver", i.constant "granite marker"] response) trigger)) := rfl
#print axioms policyHeldout0000Direct

theorem policyHeldout0001Direct (Entity Agent : Type) (i : Interpretation Entity Agent) (origin : Nat) :
  LegalCalendar.Candidate0001.qualifiedLegalFormula_0 i origin = (1 ≤ origin ∧ ((1 ≤ origin ∧ 828064 ≤ origin) → (i.atom "dockworkers all assent" [] origin) → ∀ trigger, origin ≤ trigger → i.atom "rope_basket_delivered" [] trigger → i.modal "deontic:F" [] (some "explicit-calendar:proleptic-gregorian-day1") (fun _ => ∃ response, trigger ≤ response ∧ response ≤ trigger + 7 ∧ i.atom "recount manually" [i.constant "tallyman", i.constant "burlap cargo"] response) trigger)) := rfl
#print axioms policyHeldout0001Direct
