import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the roster is active"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "read" [i.constant "Ivory Transit Scribe", i.constant "the rubber tally"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":72,\"source_id\":\"flat-eval-c178d33c2bc18cae6979493e\",\"start_char\":0}"
end LegalCalendar.Candidate0004
