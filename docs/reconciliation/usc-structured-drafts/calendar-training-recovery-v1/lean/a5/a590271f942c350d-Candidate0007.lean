import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the schedule is available"] t) t)) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "count aloud" [i.constant "Plumehaven License Curator", i.constant "the silver dockets"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":101,\"source_id\":\"object-presence-train-4d3b00cfd04d253c9ba36970\",\"start_char\":0}"
end LegalCalendar.Candidate0007
