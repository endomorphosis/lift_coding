import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the register is available"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sketch" [i.constant "The Glassbird Editor", i.constant "the amber seal"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":76,\"source_id\":\"flat-eval-9c176b01823dca0329e328ef\",\"start_char\":0}"
end LegalCalendar.Candidate0007
