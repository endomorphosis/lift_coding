import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0001
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the roster is active"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "read out" [i.constant "Ivory Transit Scribe", i.constant "the rubber tally"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":76,\"source_id\":\"flat-eval-50a14a14feb38f325027fa95\",\"start_char\":0}"
end LegalCalendar.Candidate0001
