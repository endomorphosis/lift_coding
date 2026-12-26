import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the evidence room is closed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "inspect" [i.constant "Merestone Cast Steward", i.constant "the silver tray"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":96,\"source_id\":\"flat-eval-6530fa941fe6b1634cb6ff69\",\"start_char\":0}"
end LegalCalendar.Candidate0002
