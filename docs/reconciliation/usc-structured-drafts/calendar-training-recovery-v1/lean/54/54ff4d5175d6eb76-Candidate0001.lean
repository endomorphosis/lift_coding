import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "hold" [i.constant "Belmorren Freight Board", i.constant "back the routing folders"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":58,\"source_id\":\"ranktrain-norm-78571190cede6bb61b5d474a\",\"start_char\":0}"
end LegalCalendar.Candidate0001
