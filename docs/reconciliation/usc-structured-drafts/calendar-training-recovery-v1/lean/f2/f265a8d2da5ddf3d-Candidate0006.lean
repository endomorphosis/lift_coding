import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "write" [i.constant "Kerrith Port Scribe", i.constant "the berth codes"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":46,\"source_id\":\"ranktrain-norm-34f8dcff60af2be7d7a47cdf\",\"start_char\":0}"
end LegalCalendar.Candidate0006
