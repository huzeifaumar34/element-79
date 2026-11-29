extends Node
## Carrega as cenas narrativas em JSON e aplica os efeitos das escolhas.

signal scene_changed(scene_data: Dictionary)

const STORY_PATH := "res://data/ato1.json"

var _story: Dictionary = {}
var current_scene_id: String = ""


func _ready() -> void:
    _load_story()


func _load_story() -> void:
    if not FileAccess.file_exists(STORY_PATH):
        push_error("Arquivo da historia nao encontrado: " + STORY_PATH)
        return

    var file := FileAccess.open(STORY_PATH, FileAccess.READ)
    if file == null:
        push_error("Nao foi possivel abrir a historia.")
        return

    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()

    if typeof(parsed) != TYPE_DICTIONARY:
        push_error("O arquivo da historia contem JSON invalido.")
        return

    _story = parsed


func start_new_game(code_name: String) -> void:
    if _story.is_empty():
        _load_story()
    if _story.is_empty():
        return

    GameState.reset_state()
    GameState.protagonist_name = code_name.strip_edges()
    if GameState.protagonist_name.is_empty():
        GameState.protagonist_name = "Neonio"

    current_scene_id = str(_story.get("start", "opening"))
    GameState.current_scene_id = current_scene_id
    SaveSystem.save_game()
    _emit_current_scene()


func resume_game() -> bool:
    if not SaveSystem.load_game():
        return false

    current_scene_id = GameState.current_scene_id
    if current_scene_id.is_empty():
        return false

    var scenes: Dictionary = _story.get("scenes", {})
    if not scenes.has(current_scene_id):
        return false

    _emit_current_scene()
    return true


func choose(choice: Dictionary) -> void:
    if not choice.has("next"):
        push_error("Escolha sem destino narrativo.")
        return

    var effects: Variant = choice.get("effects", {})
    if typeof(effects) == TYPE_DICTIONARY:
        GameState.apply_effects(effects)

    var new_flags: Variant = choice.get("flags", {})
    if typeof(new_flags) == TYPE_DICTIONARY:
        GameState.apply_flags(new_flags)

    current_scene_id = str(choice.get("next", ""))
    GameState.current_scene_id = current_scene_id

    if current_scene_id == "act1_end":
        GameState.apply_flags({"act1_complete": true})

    SaveSystem.save_game()
    _emit_current_scene()


func _emit_current_scene() -> void:
    var scenes: Dictionary = _story.get("scenes", {})
    if not scenes.has(current_scene_id):
        push_error("Cena nao encontrada: " + current_scene_id)
        return

    var scene_data: Dictionary = scenes[current_scene_id].duplicate(true)
    scene_data["scene_id"] = current_scene_id
    scene_data["chapter_title"] = str(_story.get("title", "ELEMENT 79"))
    scene_changed.emit(scene_data)
