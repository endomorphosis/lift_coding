import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the note is invalid"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "copy" [i.constant "Deruva Schedule Manager", i.constant "the shift totals"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":87,\"source_id\":\"reranker-norm-2aae4b0e68de5327e0084f19\",\"start_char\":0}"
end LegalCalendar.Candidate0005
