import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "draw" [i.constant "Nerith Grid Clerk", i.constant "the crossing diagrams"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"contrast-norm-f1c59987a7d9e9bd78abe04d\",\"start_char\":0}"
end LegalCalendar.Candidate0000
