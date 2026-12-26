import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the dispatch log is active"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "print" [i.constant "Corlune Stamp Keeper", i.constant "the cobalt waybill"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":81,\"source_id\":\"object-presence-train-7cd2d1c4406b2b4ddf5e6bef\",\"start_char\":0}"
end LegalCalendar.Candidate0003
