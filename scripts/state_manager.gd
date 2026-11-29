extends Node
## Estado central da narrativa. Os valores permanecem ocultos durante o jogo.

signal state_changed

const DEFAULT_VALUES: Dictionary = {
    "lealdade": 60,
    "calor": 10,
    "violencia": 0,
    "saque": 0,
    "confianca_brandt": 0,
    "controle_cesio": 50
}

var values: Dictionary = {}
var flags: Dictionary = {}
var protagonist_name: String = "Neonio"
var current_scene_id: String = ""
var unlocked_endings: Array = []


func _ready() -> void:
    reset_state()


func reset_state() -> void:
    # Os finais descobertos pertencem ao perfil e nao se perdem ao iniciar outra partida.
    var discovered_endings := unlocked_endings.duplicate(true)
    values = DEFAULT_VALUES.duplicate(true)
    flags = {}
    protagonist_name = "Neonio"
    current_scene_id = ""
    unlocked_endings = discovered_endings
    state_changed.emit()


func apply_effects(effects: Dictionary) -> void:
    for key in effects:
        if not values.has(key):
            continue
        values[key] = clampi(int(values[key]) + int(effects[key]), 0, 100)
    state_changed.emit()


func apply_flags(new_flags: Dictionary) -> void:
    for key in new_flags:
        flags[key] = new_flags[key]
    state_changed.emit()


func to_save_data() -> Dictionary:
    return {
        "version": 1,
        "values": values.duplicate(true),
        "flags": flags.duplicate(true),
        "protagonist_name": protagonist_name,
        "current_scene_id": current_scene_id,
        "unlocked_endings": unlocked_endings.duplicate(true)
    }


func load_save_data(data: Dictionary) -> void:
    values = DEFAULT_VALUES.duplicate(true)

    var saved_values: Variant = data.get("values", {})
    if typeof(saved_values) == TYPE_DICTIONARY:
        for key in DEFAULT_VALUES:
            if saved_values.has(key):
                values[key] = clampi(int(saved_values[key]), 0, 100)

    var saved_flags: Variant = data.get("flags", {})
    flags = saved_flags.duplicate(true) if typeof(saved_flags) == TYPE_DICTIONARY else {}

    protagonist_name = str(data.get("protagonist_name", "Neonio"))
    current_scene_id = str(data.get("current_scene_id", ""))

    var saved_endings: Variant = data.get("unlocked_endings", [])
    unlocked_endings = saved_endings.duplicate(true) if typeof(saved_endings) == TYPE_ARRAY else []

    state_changed.emit()
