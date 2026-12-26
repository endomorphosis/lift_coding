import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the register is available"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sketch" [i.constant "The Glassbird Editor"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":61,\"source_id\":\"flat-eval-d2ed0fc07d89b492cd9d2182\",\"start_char\":0}"
end LegalCalendar.Candidate0007
