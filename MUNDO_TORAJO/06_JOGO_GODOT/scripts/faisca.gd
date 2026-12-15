extends Node2D

var state := 0 # 0 segura, 1 aviso, 2 pulso
var animation_time := 0.0
const AREA_SIZE := Vector2(220, 34)

func _process(delta: float) -> void:
	animation_time += delta
	queue_redraw()

func set_state(value: int) -> void:
	state = clampi(value, 0, 3)
	queue_redraw()

func _draw() -> void:
	var fill := Color("#e7bd63", 0.20)
	var edge := Color("#e7bd63")
	var label := "REPOUSO"
	if state == 1:
		label = "AVISO"
		var blink := 0.48 + absf(sin(animation_time * 5.0)) * 0.32
		fill = Color(1.0, 0.72, 0.25, blink)
		edge = Color("#ffca58")
	elif state == 2:
		label = "PULSO"
		fill = Color("#ff557c", 0.68)
		edge = Color("#ff557c")
	elif state == 3:
		label = "RECUPERANDO"
		fill = Color("#8feef2", 0.14)
		edge = Color("#8feef2")
	draw_rect(Rect2(Vector2.ZERO, AREA_SIZE), fill)
	draw_rect(Rect2(Vector2.ZERO, AREA_SIZE), edge, false, 2.0)
	for x in range(12, 220, 28):
		draw_line(Vector2(x, 5), Vector2(x + 10, 29), edge, 1.5)
	draw_string(ThemeDB.fallback_font, Vector2(4, -7), "FAISCA: " + label, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color.WHITE)
