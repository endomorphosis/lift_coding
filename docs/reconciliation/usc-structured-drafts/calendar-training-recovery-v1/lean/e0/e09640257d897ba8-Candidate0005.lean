import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0005
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the bay is open"] t) t)))) → (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "unload" [i.constant "Brindle Depot Loader"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":60,\"source_id\":\"flat-eval-32d3ae7e950a6d98279d0d23\",\"start_char\":0}"
end LegalCalendar.Candidate0005
