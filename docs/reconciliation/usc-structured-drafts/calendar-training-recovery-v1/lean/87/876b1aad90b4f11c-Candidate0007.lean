import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the permit is active"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sort" [i.constant "The Everswell Desk", i.constant "the index cards"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":78,\"source_id\":\"ranktrain-norm-c401126489b10f719522fe04\",\"start_char\":0}"
end LegalCalendar.Candidate0007
