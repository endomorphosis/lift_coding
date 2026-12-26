import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the kiln is closed"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sort" [i.constant "Ulvren Glaze Aide", i.constant "the fired tiles"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":71,\"source_id\":\"fictional-joint-holdout-19cd55b79d51829a1e65ead0\",\"start_char\":0}"
end LegalCalendar.Candidate0000
