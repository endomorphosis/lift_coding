import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "check over" [i.constant "Avenforth Docket Office", i.constant "the dispatch stubs"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"ranktrain-norm-3b829c1768ee07bad7a23664\",\"start_char\":0}"
end LegalCalendar.Candidate0005
