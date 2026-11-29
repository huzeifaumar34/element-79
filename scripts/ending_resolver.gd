extends Node
## Resolve os sete finais. As condições completas entram nas próximas fases.

func resolve() -> String:
    var stats: Dictionary = GameState.values
    var flags: Dictionary = GameState.flags

    # A ordem segue a prioridade narrativa definida no documento de design.
    if bool(flags.get("radio_exposed", false)) and bool(flags.get("investigated_reserve", false)):
        return "the_setup"

    if bool(flags.get("choose_sacrifice", false)) and bool(flags.get("ferro_alive", true)):
        return "sacrifice"

    if int(stats.get("confianca_brandt", 0)) >= 75:
        return "agreement"

    if int(stats.get("lealdade", 0)) <= 20:
        return "betrayal"

    if int(stats.get("calor", 0)) >= 75:
        return "captured"

    if int(stats.get("saque", 0)) >= 75 and int(stats.get("violencia", 0)) >= 50 and bool(flags.get("cesio_ally", false)):
        return "kingpin"

    if int(stats.get("violencia", 0)) <= 20 and int(stats.get("calor", 0)) <= 30 and int(stats.get("lealdade", 0)) >= 70 and int(stats.get("controle_cesio", 0)) >= 50:
        return "perfect_heist"

    return ""


func register_ending(ending_id: String) -> void:
    if ending_id.is_empty():
        return
    if not GameState.unlocked_endings.has(ending_id):
        GameState.unlocked_endings.append(ending_id)
        SaveSystem.save_game()
