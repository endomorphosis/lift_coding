import Init
namespace AuthoredString
theorem docked_cradle_records_exact_mark : ∀ (Entity : Type) (carrier cradle : Entity) (CarrierDockedAtCradle CradleApprovedForCarrier : Entity → Entity → Prop) (CradleRecordsForCarrier : Entity → Entity → String → Prop), (∀ carrier cradle : Entity, CarrierDockedAtCradle carrier cradle → CradleApprovedForCarrier cradle carrier → CradleRecordsForCarrier cradle carrier "OPTIQUE—«CRÊTE»") → CarrierDockedAtCradle carrier cradle → CradleApprovedForCarrier cradle carrier → CradleRecordsForCarrier cradle carrier "OPTIQUE—«CRÊTE»" := by
  intro Entity carrier cradle docked approved records rule scope permit
  have recording_if_approved : approved cradle carrier → records cradle carrier "OPTIQUE—«CRÊTE»" := rule carrier cradle scope
  have exact_record : records cradle carrier "OPTIQUE—«CRÊTE»" := recording_if_approved permit
  exact exact_record
end AuthoredString
