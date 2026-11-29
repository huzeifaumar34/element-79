extends Control
## Tela provisória da Fase 0: só prova que o APK exporta e abre.
## O motor de cenas (SceneManager, StateManager, ...) entra na Fase 1.

const GOLD := Color("#d4af37")
const BLACK := Color("#0a0a0a")
const ALERT_RED := Color("#b3261e")


func _ready() -> void:
	var bg := ColorRect.new()
	bg.color = BLACK
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_FULL_RECT)
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 24)
	add_child(box)

	box.add_child(_label("Au", 64, GOLD))
	box.add_child(_label("79", 320, GOLD))
	box.add_child(_label("ELEMENT 79", 72, GOLD))
	box.add_child(_label("Fase 0: pipeline do APK", 36, ALERT_RED))


func _label(text: String, size: int, color: Color) -> Label:
	var l := Label.new()
	l.text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	return l
