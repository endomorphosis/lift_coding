import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the registry is open"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "read aloud" [i.constant "Vandrel Signal Clerk", i.constant "the tin tally"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":76,\"source_id\":\"object-presence-train-dce8483b708a88b2939e7f95\",\"start_char\":0}"
end LegalCalendar.Candidate0002
