import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the file is complete"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "sign" [i.constant "Brónze Port Warden", i.constant "out"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":71,\"source_id\":\"flat-eval-b4be69bdbbd15da220ad240a\",\"start_char\":0}"
end LegalCalendar.Candidate0002
