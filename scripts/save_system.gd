extends Node
## Guarda o progresso no armazenamento privado do aplicativo.

const SAVE_PATH := "user://element79_save.json"


func has_save() -> bool:
    return FileAccess.file_exists(SAVE_PATH)


func save_game() -> bool:
    var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    if file == null:
        push_error("Nao foi possivel abrir o arquivo de salvamento.")
        return false

    file.store_string(JSON.stringify(GameState.to_save_data()))
    file.close()
    return true


func load_game() -> bool:
    if not has_save():
        return false

    var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
    if file == null:
        push_error("Nao foi possivel ler o arquivo de salvamento.")
        return false

    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()

    if typeof(parsed) != TYPE_DICTIONARY:
        push_error("O arquivo de salvamento esta invalido.")
        return false

    GameState.load_save_data(parsed)
    return true


func delete_save() -> void:
    if has_save():
        DirAccess.remove_absolute(ProjectSettings.globalize_path(SAVE_PATH))
