import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "appeal" [i.constant "Islewick Review Officer", i.constant "the narrow permit ruling"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"flat-eval-0233234260d7db356efd622c\",\"start_char\":0}"
end LegalCalendar.Candidate0005
