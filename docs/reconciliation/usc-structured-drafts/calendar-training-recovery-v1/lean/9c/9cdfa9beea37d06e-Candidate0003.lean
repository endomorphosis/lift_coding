import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish" [i.constant "Crescent Review Office", i.constant "inspection bulletins"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":160,\"source_id\":\"natural-f122dff62aacbc68\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "the docket is open"] t) t) ∧ (¬ (((fun t => i.atom "declared_qualifier" [i.constant "an appeal is received"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "Beacon Records Board", i.constant "review worksheets"] t)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":160,\"source_id\":\"natural-f122dff62aacbc68\",\"start_char\":0}"
end LegalCalendar.Candidate0003
