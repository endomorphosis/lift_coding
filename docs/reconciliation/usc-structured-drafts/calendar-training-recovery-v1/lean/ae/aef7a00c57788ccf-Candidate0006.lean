import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pass" [i.constant "Carwend Post Steward", i.constant "the receipt envelopes"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":57,\"source_id\":\"ranktrain-norm-07bbd4446a6ff26386878263\",\"start_char\":0}"
end LegalCalendar.Candidate0006
