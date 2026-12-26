import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the ledger is incomplete"] t) t)) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "broadcast" [i.constant "Winterwick Chamber Recorder", i.constant "the silver bulletin"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":96,\"source_id\":\"object-presence-train-152a8b037de3d050dc9adae3\",\"start_char\":0}"
end LegalCalendar.Candidate0003
