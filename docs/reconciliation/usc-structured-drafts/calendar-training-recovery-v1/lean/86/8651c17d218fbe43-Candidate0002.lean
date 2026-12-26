import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "pass on" [i.constant "Carwend Post Steward", i.constant "the receipt envelopes"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"ranktrain-norm-c48d1ec7ad7ff5e09266c5b4\",\"start_char\":0}"
end LegalCalendar.Candidate0002
