import Init
namespace AuthoredString
theorem dispatch_required_display_missing : ∀ (Entity : Type) (console rack : Entity) (ConsolePairedWithRack ConsoleCertifiedForRack : Entity → Entity → Prop) (ConsoleDisplaysToRack : Entity → Entity → String → Prop), (∀ console rack : Entity, ConsolePairedWithRack console rack → ConsoleCertifiedForRack console rack → ConsoleDisplaysToRack console rack "GATE—\"NÓRTH\"") → ConsolePairedWithRack console rack → ¬ ConsoleDisplaysToRack console rack "GATE—\"NÓRTH\"" → ¬ ConsoleCertifiedForRack console rack := by
  intro Entity console rack paired certified displayed rule scope absent valid
  have display_if_certified : certified console rack → displayed console rack "GATE—\"NÓRTH\"" := rule console rack scope
  have actual_display : displayed console rack "GATE—\"NÓRTH\"" := display_if_certified valid
  have contradiction : False := absent actual_display
  exact contradiction
end AuthoredString
