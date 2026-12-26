import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the gate is closed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "set" [i.constant "The Helmridge Records Unit", i.constant "the inventory seals"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":93,\"source_id\":\"ranktrain-norm-6e210a02f1e278a71b729ada\",\"start_char\":0}"
end LegalCalendar.Candidate0006
