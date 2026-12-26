import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0006
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the bay is open"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "unload" [i.constant "Brindle Depot Loader", i.constant "the signed parcel"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":78,\"source_id\":\"flat-eval-b154eabcd9cd2e04f7caded6\",\"start_char\":0}"
end LegalCalendar.Candidate0006
