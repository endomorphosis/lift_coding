import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "the tally is invalid"] t) t)))) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "attest" [i.constant "Oakhaven Ballot", i.constant "."] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":65,\"source_id\":\"flat-eval-fab66b1f005bb0c8138c96f1\",\"start_char\":0}"
end LegalCalendar.Candidate0003
