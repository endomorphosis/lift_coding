import Init
namespace AuthoredString
theorem docked_cradle_records_exact_mark : ∀ (Entity : Type) (carrier cradle : Entity) (CarrierDockedAtCradle CradleApprovedForCarrier : Entity → Entity → Prop) (CradleRecordsForCarrier : Entity → Entity → String → Prop), (∀ carrier cradle : Entity, CarrierDockedAtCradle carrier cradle → CradleApprovedForCarrier cradle carrier → CradleRecordsForCarrier cradle carrier "OPTIQUE—«CRÊTE»") → CarrierDockedAtCradle carrier cradle → CradleApprovedForCarrier cradle carrier → CradleRecordsForCarrier cradle carrier "OPTIQUE—«CRÊTE»" := by
  intro Entity carrier cradle docked approved records rule scope permit
  exact rule carrier cradle scope permit
end AuthoredString
