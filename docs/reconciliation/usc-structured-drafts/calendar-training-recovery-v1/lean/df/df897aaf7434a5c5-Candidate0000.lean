import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0000
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the tablet is sealed"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "copy out the hearing" [i.constant "Jademere Overseer"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":80,\"source_id\":\"flat-eval-36b32b2ec83cb6a1f04b5cfb\",\"start_char\":0}"
end LegalCalendar.Candidate0000
