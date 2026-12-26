import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the office is unavailable"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "consult Kelbrook" [i.constant "The Marrow Census Auditor", i.constant "Storekeeper"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":92,\"source_id\":\"flat-eval-fd815d113d17cba9e2d64185\",\"start_char\":0}"
end LegalCalendar.Candidate0004
