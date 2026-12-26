import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "a receipt is recorded"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "review" [i.constant "Northern Grant Panel,", i.constant "all transfer forms"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":90,\"source_id\":\"coordinate-rehearsal-a5cceda9ebc4a5cd4c49\",\"start_char\":0}"
end LegalCalendar.Candidate0000
