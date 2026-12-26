import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "an inquiry is pending"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "The Central Ledger Office", i.constant "monthly reports"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":92,\"source_id\":\"coordinate-rehearsal-319abf4c489ac01073d1\",\"start_char\":0}"
end LegalCalendar.Candidate0007
