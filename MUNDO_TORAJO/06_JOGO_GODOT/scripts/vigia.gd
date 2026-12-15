extends Node2D

var alerted := false
var behavior_state := "PATRULHA"
var animation_time := 0.0

func _process(delta: float) -> void:
	animation_time += delta
	queue_redraw()

func set_alert(value: bool) -> void:
	alerted = value
	queue_redraw()

func set_behavior_state(value: String) -> void:
	behavior_state = value
	alerted = value == "PERSEGUIÇÃO" or value == "INVESTIGAÇÃO"
	queue_redraw()

func _draw() -> void:
	var body_color := Color("#ff557c") if behavior_state == "PERSEGUIÇÃO" else (Color("#ffca58") if behavior_state == "INVESTIGAÇÃO" else Color("#a98cff"))
	var pulse := 1.0 + sin(animation_time * 4.0) * 0.06
	draw_circle(Vector2.ZERO, 18.0 * pulse, Color("#ff557c", 0.12) if alerted else Color("#8f75cf", 0.12))
	draw_colored_polygon(PackedVector2Array([Vector2(-11, -12), Vector2(11, -12), Vector2(15, 8), Vector2(0, 17), Vector2(-15, 8)]), body_color)
	draw_rect(Rect2(-8, -5, 16, 4), Color("#101020"))
	draw_rect(Rect2(-6, -4, 4, 2), Color("#8feef2"))
	draw_rect(Rect2(2, -4, 4, 2), Color("#8feef2"))
	if alerted:
		draw_arc(Vector2.ZERO, 25.0, -2.7, -0.4, 20, Color("#ff557c"), 2.0)
