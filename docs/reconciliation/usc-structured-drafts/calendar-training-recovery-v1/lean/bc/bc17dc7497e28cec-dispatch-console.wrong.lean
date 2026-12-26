import Init
namespace AuthoredString
theorem dispatch_required_display_missing : ∀ (Entity : Type) (console rack : Entity) (ConsolePairedWithRack ConsoleCertifiedForRack : Entity → Entity → Prop) (ConsoleDisplaysToRack : Entity → Entity → String → Prop), (∀ console rack : Entity, ConsolePairedWithRack console rack → ConsoleCertifiedForRack console rack → ConsoleDisplaysToRack console rack "GATE—\"NÓRTH\"") → ConsolePairedWithRack console rack → ¬ ConsoleDisplaysToRack console rack "GATE—\"NÓRTH\"" → ¬ ConsoleCertifiedForRack console rack := by
  intro Entity console rack paired certified displayed rule scope absent valid
  have _reversed_scope : paired rack console := scope
  exact absent (rule console rack scope valid)
end AuthoredString
