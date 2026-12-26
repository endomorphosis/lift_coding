import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the register is open"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "admit a claim" [i.constant "Café Board"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":125,\"source_id\":\"fixture:flat-action-phrases\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the permit is active"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "check over" [i.constant "Zulu Registry", i.constant "the notices"] t)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":125,\"source_id\":\"fixture:flat-action-phrases\",\"start_char\":0}"
end LegalCalendar.Candidate0000
