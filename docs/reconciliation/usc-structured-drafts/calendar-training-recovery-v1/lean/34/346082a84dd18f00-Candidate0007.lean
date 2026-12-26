import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0007
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:F" [] (some "explicit-clock:instantaneous") (fun t => i.atom "duplicate" [i.constant "Tarnfold Keeper", i.constant "the vellum permit"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":53,\"source_id\":\"flat-eval-2d81928a1de10f7a2a472179\",\"start_char\":0}"
end LegalCalendar.Candidate0007
