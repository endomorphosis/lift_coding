import LegalCalendar.Prelude
namespace LegalCalendar.Candidate0003
def qualifiedLegalFormula_0 {Entity Agent : Type} (i : Interpretation Entity Agent) : Nat → Prop := (i.modal "deontic:O" [] (some "explicit-clock:instantaneous") (fun t => i.atom "measure" [i.constant "Erloven Winch Keeper", i.constant "the brass screen within three hours after the viewing chamber seals"] t))
def originalFormulaProvenance_0 : String := "{\"citation\":null,\"end_char\":103,\"source_id\":\"source-cue-0cab2c8de5201700e827ed9c\",\"start_char\":0}"
end LegalCalendar.Candidate0003
