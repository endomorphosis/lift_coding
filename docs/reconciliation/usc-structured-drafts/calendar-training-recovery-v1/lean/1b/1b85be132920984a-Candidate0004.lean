import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0004
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the harrowden permit is active"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "Harrowden Registry", i.constant "the harrowden register number 126"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":109,\"source_id\":\"grounding-train-64d3bbf69b6ab117a429\",\"start_char\":0}"
end LegalCalendar.Candidate0004
