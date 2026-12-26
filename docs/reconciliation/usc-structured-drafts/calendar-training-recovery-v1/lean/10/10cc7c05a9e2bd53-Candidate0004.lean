import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "appeal" [i.constant "Islewick Review Officer", i.constant "."] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":35,\"source_id\":\"flat-eval-c57befa59c56d8a2b408640b\",\"start_char\":0}"
end LegalCalendar.Candidate0004
