import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the registry is open"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "notify Gildmere" [i.constant "Virelia Licensing Clerk", i.constant "Signal Warden"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":84,\"source_id\":\"flat-eval-1037fbc4b93c9f7f2d153c7a\",\"start_char\":0}"
end LegalCalendar.Candidate0007
