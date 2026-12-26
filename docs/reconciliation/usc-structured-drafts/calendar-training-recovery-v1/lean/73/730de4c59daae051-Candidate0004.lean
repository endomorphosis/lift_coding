import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pass the receipt" [i.constant "Carwend Post Steward", i.constant "envelopes"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":57,\"source_id\":\"ranktrain-norm-07bbd4446a6ff26386878263\",\"start_char\":0}"
end LegalCalendar.Candidate0004
