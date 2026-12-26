import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the record is sealed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "visit Selstren" [i.constant "Renthwin Port Clerk", i.constant "Field Archivist"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":95,\"source_id\":\"ranktrain-norm-1a0725511b4256db28ba5ee7\",\"start_char\":0}"
end LegalCalendar.Candidate0004
