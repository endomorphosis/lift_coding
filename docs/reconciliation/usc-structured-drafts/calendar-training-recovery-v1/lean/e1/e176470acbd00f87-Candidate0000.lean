import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the tally index is sealed"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "keep in reserve" [i.constant "Liorvek Hearth Registrar", i.constant "the wax tally"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":93,\"source_id\":\"conditioned-rank-test-82fe9b82368f5b2215084d76\",\"start_char\":0}"
end LegalCalendar.Candidate0000
