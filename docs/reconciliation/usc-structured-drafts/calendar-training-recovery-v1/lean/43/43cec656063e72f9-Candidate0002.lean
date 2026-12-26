import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0002
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => (((fun t => i.atom "declared_qualifier" [i.constant "an application is filed"] t) t)) → (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "retain" [i.constant "Harbor Permit Office", i.constant "inspection receipts"] t)) t)
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":158,\"source_id\":\"natural-bfbb4fc897323442\",\"start_char\":0}"
def qualifiedLegalFormula_1 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (fun t => ((¬ (((fun t => i.atom "declared_qualifier" [i.constant "a docket is sealed"] t) t)))) → (i.modal "deontic:P" [] (some "explicit-clock:instantaneous") (fun t => i.atom "publish" [i.constant "The Town Archivist", i.constant "quarterly abstracts"] t)) t)
def originalFormulaProvenance_1 : String := "{\"citation\":null,\"end_char\":158,\"source_id\":\"natural-bfbb4fc897323442\",\"start_char\":0}"
end LegalCalendar.Candidate0002
