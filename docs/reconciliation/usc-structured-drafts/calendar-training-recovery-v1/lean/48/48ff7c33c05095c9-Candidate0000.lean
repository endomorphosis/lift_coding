import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "an authorization expires"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "Palisade Registry", i.constant "delivery logs"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":157,\"source_id\":\"fresh-norm-2a6b217a894c7523\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a ballot is approved"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "archive" [i.constant "Palisade Registry", i.constant "amended notices"] t)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":157,\"source_id\":\"fresh-norm-2a6b217a894c7523\",\"start_char\":0}"
end LegalCalendar.Candidate0000
