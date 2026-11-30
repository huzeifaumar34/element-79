extends Control
## Interface principal de Element 79. Construida por codigo para facilitar a primeira fase.

const GOLD := Color("#d4af37")
const BLACK := Color("#090909")
const PANEL := Color("#171512")
const WHITE := Color("#f0eadb")
const MUTED := Color("#9a927f")
const ALERT_RED := Color("#b3261e")
const ELEMENTS_PATH := "res://data/elements.json"
const CELL_SIZE := Vector2(52, 60)

var _elements: Array = []
var _selected_element: Dictionary = {}
var _detail_label: Label
var _confirm_button: Button


func _ready() -> void:
    if not StoryEngine.scene_changed.is_connected(_render_story):
        StoryEngine.scene_changed.connect(_render_story)
    _show_menu()


func _build_page() -> VBoxContainer:
    for child in get_children():
        remove_child(child)
        child.queue_free()

    var background := ColorRect.new()
    background.color = BLACK
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    background.mouse_filter = Control.MOUSE_FILTER_IGNORE
    add_child(background)

    var margin := MarginContainer.new()
    margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    margin.add_theme_constant_override("margin_left", 48)
    margin.add_theme_constant_override("margin_right", 48)
    margin.add_theme_constant_override("margin_top", 52)
    margin.add_theme_constant_override("margin_bottom", 52)
    add_child(margin)

    var page := VBoxContainer.new()
    page.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    page.size_flags_vertical = Control.SIZE_EXPAND_FILL
    page.add_theme_constant_override("separation", 18)
    margin.add_child(page)
    return page


func _make_label(value: String, font_size: int, color: Color, centered: bool = false) -> Label:
    var label := Label.new()
    label.text = value
    label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    label.add_theme_font_size_override("font_size", font_size)
    label.add_theme_color_override("font_color", color)
    if centered:
        label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    return label


func _make_button(caption: String, action: Callable, primary: bool = false) -> Button:
    var button := Button.new()
    button.text = caption
    button.custom_minimum_size = Vector2(0, 94)
    button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    button.add_theme_font_size_override("font_size", 25)
    button.add_theme_color_override("font_color", BLACK if primary else GOLD)
    button.add_theme_color_override("font_hover_color", WHITE)
    button.add_theme_color_override("font_pressed_color", WHITE)

    var normal := StyleBoxFlat.new()
    normal.bg_color = GOLD if primary else PANEL
    normal.border_color = GOLD
    normal.set_border_width_all(2)
    normal.set_corner_radius_all(12)

    var hover := StyleBoxFlat.new()
    hover.bg_color = Color("#4a3d18") if primary else Color("#29251d")
    hover.border_color = GOLD
    hover.set_border_width_all(2)
    hover.set_corner_radius_all(12)

    var pressed := StyleBoxFlat.new()
    pressed.bg_color = Color("#8f7424")
    pressed.border_color = GOLD
    pressed.set_border_width_all(2)
    pressed.set_corner_radius_all(12)

    button.add_theme_stylebox_override("normal", normal)
    button.add_theme_stylebox_override("hover", hover)
    button.add_theme_stylebox_override("pressed", pressed)
    button.add_theme_stylebox_override("focus", normal)
    button.pressed.connect(action)
    return button


func _show_menu() -> void:
    var page := _build_page()
    page.alignment = BoxContainer.ALIGNMENT_CENTER
    page.add_child(_make_label("Au", 38, GOLD, true))
    page.add_child(_make_label("79", 220, GOLD, true))
    page.add_child(_make_label("ELEMENT 79", 48, GOLD, true))
    page.add_child(_make_label("Uma história. Sete destinos.", 26, WHITE, true))

    var spacer := Control.new()
    spacer.custom_minimum_size = Vector2(0, 28)
    page.add_child(spacer)

    page.add_child(_make_button("NOVA HISTÓRIA", Callable(self, "_show_codename_selection"), true))
    if SaveSystem.has_save():
        page.add_child(_make_button("CONTINUAR", Callable(self, "_continue_game")))

    page.add_child(_make_label("CAPÍTULO 1  •  VALMORA", 18, MUTED, true))


func _load_elements() -> void:
    if not _elements.is_empty():
        return
    var file := FileAccess.open(ELEMENTS_PATH, FileAccess.READ)
    if file == null:
        push_error("Tabela periodica nao encontrada: " + ELEMENTS_PATH)
        return
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) == TYPE_DICTIONARY and parsed.has("elements"):
        _elements = parsed["elements"]


func _make_element_button(element: Dictionary) -> Button:
    var locked: bool = bool(element.get("locked", false))
    var button := Button.new()
    button.text = str(element.get("symbol", "?"))
    button.custom_minimum_size = CELL_SIZE
    button.add_theme_font_size_override("font_size", 20)
    button.add_theme_color_override("font_color", MUTED if locked else GOLD)
    button.add_theme_color_override("font_hover_color", WHITE)
    button.add_theme_color_override("font_pressed_color", BLACK)

    var normal := StyleBoxFlat.new()
    normal.bg_color = BLACK if locked else PANEL
    normal.border_color = MUTED if locked else GOLD
    normal.set_border_width_all(1)
    normal.set_corner_radius_all(6)

    var pressed := StyleBoxFlat.new()
    pressed.bg_color = GOLD
    pressed.border_color = GOLD
    pressed.set_border_width_all(1)
    pressed.set_corner_radius_all(6)

    button.add_theme_stylebox_override("normal", normal)
    button.add_theme_stylebox_override("hover", normal)
    button.add_theme_stylebox_override("pressed", pressed)
    button.add_theme_stylebox_override("focus", pressed)
    button.pressed.connect(Callable(self, "_on_element_selected").bind(element))
    return button


func _show_codename_selection() -> void:
    _load_elements()
    _selected_element = {}

    var page := _build_page()
    page.alignment = BoxContainer.ALIGNMENT_CENTER
    page.add_child(_make_label("ESCOLHA O SEU ELEMENTO", 36, GOLD, true))
    page.add_child(_make_label("O elemento que escolher será o seu nome de código. Os elementos da equipa estão reservados.", 22, WHITE, true))

    var grid := GridContainer.new()
    grid.columns = 18
    grid.add_theme_constant_override("h_separation", 2)
    grid.add_theme_constant_override("v_separation", 2)
    grid.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
    page.add_child(grid)

    var cells: Dictionary = {}
    for element_variant in _elements:
        var element: Dictionary = element_variant
        cells[Vector2i(int(element["col"]), int(element["row"]))] = element

    for row in range(1, 11):
        for col in range(1, 19):
            var key := Vector2i(col, row)
            if cells.has(key):
                grid.add_child(_make_element_button(cells[key]))
            else:
                var spacer := Control.new()
                spacer.custom_minimum_size = CELL_SIZE if row != 8 else Vector2(CELL_SIZE.x, 18)
                grid.add_child(spacer)

    _detail_label = _make_label("Toque num elemento.", 28, WHITE, true)
    page.add_child(_detail_label)

    _confirm_button = _make_button("ASSUMIR ESTE CODINOME", Callable(self, "_confirm_element"), true)
    _confirm_button.disabled = true
    page.add_child(_confirm_button)
    page.add_child(_make_button("VOLTAR", Callable(self, "_show_menu")))


func _on_element_selected(element: Dictionary) -> void:
    var number: int = int(element.get("number", 0))
    var header := "%d  ·  %s  ·  %s" % [number, str(element.get("symbol", "")), str(element.get("name", ""))]
    if bool(element.get("locked", false)):
        _selected_element = {}
        _detail_label.text = header + "\nReservado para a equipa."
        _confirm_button.disabled = true
    else:
        _selected_element = element
        _detail_label.text = header
        _confirm_button.disabled = false


func _confirm_element() -> void:
    if _selected_element.is_empty():
        return
    _start_new_game(str(_selected_element.get("name", "Carbono")))


func _start_new_game(code_name: String) -> void:
    StoryEngine.start_new_game(code_name)


func _continue_game() -> void:
    if not StoryEngine.resume_game():
        _show_menu()


func _render_story(scene_data: Dictionary) -> void:
    var page := _build_page()
    page.add_child(_make_label("ELEMENT 79  /  ATO I", 18, GOLD))

    var image_path := str(scene_data.get("image", ""))
    if not image_path.is_empty() and ResourceLoader.exists(image_path):
        var picture := TextureRect.new()
        picture.texture = load(image_path)
        picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
        picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
        picture.custom_minimum_size = Vector2(0, 540)
        picture.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        page.add_child(picture)
    page.add_child(_make_label(str(scene_data.get("title", "Valmora")), 46, WHITE))
    page.add_child(_make_label(str(scene_data.get("speaker", "NARRADOR")), 17, ALERT_RED))

    var scroll := ScrollContainer.new()
    scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
    scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    page.add_child(scroll)

    var story_body := VBoxContainer.new()
    story_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    story_body.add_theme_constant_override("separation", 16)
    scroll.add_child(story_body)
    story_body.add_child(_make_label(str(scene_data.get("text", "")), 29, WHITE))

    if bool(scene_data.get("is_ending", false)):
        page.add_child(_make_label("CAPÍTULO 1 CONCLUÍDO", 18, GOLD, true))
        page.add_child(_make_button("VOLTAR AO MENU", Callable(self, "_show_menu"), true))
        page.add_child(_make_button("RECOMEÇAR", Callable(self, "_show_codename_selection")))
    else:
        var choices: Array = scene_data.get("choices", [])
        for choice_variant in choices:
            var choice: Dictionary = choice_variant
            var button := _make_button(
                str(choice.get("label", "Continuar")),
                Callable(self, "_on_choice_selected").bind(choice)
            )
            page.add_child(button)

    page.add_child(_make_label("CODINOME: " + GameState.protagonist_name, 15, MUTED, true))


func _on_choice_selected(choice: Dictionary) -> void:
    StoryEngine.choose(choice)
