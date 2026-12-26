import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "lock away" [i.constant "Ledge Officer", i.constant "the birch register"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":56,\"source_id\":\"conditioned-rank-test-34d1f1012ffa741be847f625\",\"start_char\":0}"
end LegalCalendar.Candidate0004
