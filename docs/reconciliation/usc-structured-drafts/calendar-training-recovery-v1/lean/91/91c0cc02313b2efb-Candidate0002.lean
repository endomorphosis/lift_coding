import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "check" [i.constant "Avenforth Docket Office", i.constant "the dispatch stubs"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":55,\"source_id\":\"ranktrain-norm-6bcfbf46e54f104268ffea02\",\"start_char\":0}"
end LegalCalendar.Candidate0002
