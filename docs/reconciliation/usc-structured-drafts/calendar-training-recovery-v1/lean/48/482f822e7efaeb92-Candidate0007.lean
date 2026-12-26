import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "draw" [i.constant "Nerith Grid Clerk", i.constant "the crossing diagrams"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":50,\"source_id\":\"contrast-norm-839126f23ed555cf76338917\",\"start_char\":0}"
end LegalCalendar.Candidate0007
