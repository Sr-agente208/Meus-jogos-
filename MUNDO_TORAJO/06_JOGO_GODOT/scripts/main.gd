extends Node2D

const PLAYER_START := Vector2(110, 430)
const TERMINAL_POSITION := Vector2(310, 340)
const RECORD_POSITIONS := [Vector2(320, 110), Vector2(510, 420)]
const EXIT_RECT := Rect2(850, 250, 24, 100)

@onready var player: CharacterBody2D = $Player

var door_body: StaticBody2D

var wall_rects: Array[Rect2] = [
	Rect2(0, 0, 960, 24),
	Rect2(0, 516, 960, 24),
	Rect2(0, 0, 24, 540),
	Rect2(936, 0, 24, 540),
	Rect2(210, 24, 24, 210),
	Rect2(210, 330, 24, 186),
	Rect2(400, 24, 24, 150),
	Rect2(400, 270, 24, 246),
	Rect2(590, 24, 24, 230),
	Rect2(590, 350, 24, 166),
	Rect2(760, 24, 24, 180)
]

var records_found: Array[bool] = [false, false]
var terminal_solved := false
var terminal_input := ""
var terminal_open := false
var powered := false
var door_open := false
var finished := false
var integrity := 100.0
var entity_position := Vector2(690, 110)
var status_message := "O complexo está sem energia. Encontre o terminal."
var prompt_message := "WASD / setas: mover  |  E: interagir"

func _ready() -> void:
	_create_colliders()
	player.global_position = PLAYER_START
	queue_redraw()

func _create_colliders() -> void:
	for rect in wall_rects:
		_add_wall(rect)
	door_body = _add_wall(EXIT_RECT)

func _add_wall(rect: Rect2) -> StaticBody2D:
	var body := StaticBody2D.new()
	body.position = rect.position + rect.size / 2.0
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = rect.size
	collision.shape = shape
	body.add_child(collision)
	add_child(body)
	return body

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return

	if event.keycode == KEY_ESCAPE:
		terminal_open = false
		player.set_physics_process(true)
		return

	if event.keycode == KEY_E and not finished:
		if terminal_open:
			_submit_terminal()
		else:
			_interact()
		return

	if terminal_open:
		if event.keycode >= KEY_0 and event.keycode <= KEY_9:
			if terminal_input.length() < 3:
				terminal_input += str(event.keycode - KEY_0)
				status_message = "Sequência: " + terminal_input + "  |  E: confirmar"
		elif event.keycode == KEY_BACKSPACE:
			terminal_input = terminal_input.left(maxi(0, terminal_input.length() - 1))
		queue_redraw()
		return

	if event.keycode == KEY_B:
		get_tree().change_scene_to_file("res://scenes/battle_arena.tscn")
		return

	if event.keycode == KEY_R:
		_reset_demo()

func _process(delta: float) -> void:
	if finished:
		queue_redraw()
		return

	if powered:
		var chase_direction := (player.global_position - entity_position).normalized()
		entity_position += chase_direction * 62.0 * delta
		if player.global_position.distance_to(entity_position) < 30.0:
			integrity = maxf(0.0, integrity - 19.0 * delta)
			if integrity <= 0.0:
				integrity = 55.0
				player.global_position = PLAYER_START
				status_message = "SINAL PERDIDO — retorno ao último ponto."
	
	for i in range(RECORD_POSITIONS.size()):
		if not records_found[i] and player.global_position.distance_to(RECORD_POSITIONS[i]) < 22.0:
			status_message = "Registro próximo. Pressione E para coletar."
			break

	if door_open and player.global_position.x > 910.0:
		finished = true
		status_message = "CONEXÃO LOCAL: 02 USUÁRIOS — FIM DO PROTÓTIPO."

	queue_redraw()

func _interact() -> void:
	if not terminal_solved and player.global_position.distance_to(TERMINAL_POSITION) < 58.0:
		terminal_open = true
		player.set_physics_process(false)
		terminal_input = ""
		status_message = "TERMINAL: digite 208 e pressione E para confirmar."
		return

	for i in range(RECORD_POSITIONS.size()):
		if not records_found[i] and player.global_position.distance_to(RECORD_POSITIONS[i]) < 28.0:
			records_found[i] = true
			status_message = "REGISTRO " + str(i + 1) + " coletado."
			_check_exit()
			return

	if door_open:
		status_message = "A saída está liberada. Atravesse a porta."

func _submit_terminal() -> void:
	if terminal_input == "208":
		terminal_solved = true
		powered = true
		terminal_open = false
		player.set_physics_process(true)
		status_message = "ENERGIA RESTAURADA. MOVIMENTO DETECTADO."
		_check_exit()
	else:
		status_message = "SEQUÊNCIA INCORRETA. Tente novamente."
		terminal_input = ""
	queue_redraw()

func _check_exit() -> void:
	if terminal_solved and records_found[0] and records_found[1]:
		door_open = true
		if is_instance_valid(door_body):
			door_body.queue_free()
		status_message = "OBJETIVOS concluídos. A saída foi liberada."

func _reset_demo() -> void:
	player.global_position = PLAYER_START
	records_found = [false, false]
	terminal_solved = false
	terminal_input = ""
	terminal_open = false
	player.set_physics_process(true)
	powered = false
	door_open = false
	if not is_instance_valid(door_body):
		door_body = _add_wall(EXIT_RECT)
	finished = false
	integrity = 100.0
	entity_position = Vector2(690, 110)
	status_message = "O complexo está sem energia. Encontre o terminal."
	queue_redraw()

func _draw() -> void:
	draw_rect(Rect2(0, 0, 960, 540), Color("#101020"))
	for x in range(24, 960, 48):
		draw_line(Vector2(x, 24), Vector2(x, 516), Color("#252544"), 1.0)
	for y in range(24, 540, 48):
		draw_line(Vector2(24, y), Vector2(936, y), Color("#252544"), 1.0)

	for rect in wall_rects:
		draw_rect(rect, Color("#282747"))

	draw_rect(Rect2(TERMINAL_POSITION - Vector2(21, 21), Vector2(42, 42)), Color("#4e4777"))
	draw_rect(Rect2(TERMINAL_POSITION - Vector2(12, 12), Vector2(24, 7)), Color("#65e5ed") if terminal_solved else Color("#a58cff"))
	draw_string(ThemeDB.fallback_font, TERMINAL_POSITION + Vector2(-28, 40), "TERMINAL", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#c9c5ef"))

	for i in range(RECORD_POSITIONS.size()):
		if not records_found[i]:
			draw_circle(RECORD_POSITIONS[i], 14.0, Color("#65e5ed", 0.20))
			draw_circle(RECORD_POSITIONS[i], 7.0, Color("#65e5ed"))

	draw_rect(EXIT_RECT, Color("#65e5ed") if door_open else Color("#6b3d75"))

	if powered:
		draw_circle(entity_position, 17.0, Color("#ff557c"))
		draw_circle(entity_position + Vector2(-5, -3), 2.0, Color("#160b20"))
		draw_circle(entity_position + Vector2(5, -3), 2.0, Color("#160b20"))

	draw_string(ThemeDB.fallback_font, Vector2(24, 22), "ALGORTHOMUS.EXE  //  CAPÍTULO 01 — PROTÓTIPO GODOT 2D", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#a98cff"))
	draw_string(ThemeDB.fallback_font, Vector2(24, 510), "INTEGRIDADE DIGITAL: " + str(roundi(integrity)) + "%", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#8feef2"))
	draw_string(ThemeDB.fallback_font, Vector2(420, 510), "REGISTROS: " + str(records_found.count(true)) + " / 2", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#8feef2"))

	if terminal_open:
		draw_rect(Rect2(250, 185, 460, 170), Color("#090914", 0.96))
		draw_rect(Rect2(250, 185, 460, 170), Color("#a58cff"), false, 2.0)
		draw_string(ThemeDB.fallback_font, Vector2(280, 225), "TERMINAL DE MANUTENÇÃO", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#a58cff"))
		draw_string(ThemeDB.fallback_font, Vector2(280, 265), "Digite a sequência: 208", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.WHITE)
		draw_string(ThemeDB.fallback_font, Vector2(280, 305), terminal_input + "   |   E: confirmar   ESC: fechar", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#8feef2"))

	if finished:
		draw_rect(Rect2(0, 0, 960, 540), Color("#050510", 0.82))
		draw_string(ThemeDB.fallback_font, Vector2(190, 255), "CONEXÃO LOCAL: 02 USUÁRIOS", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#8feef2"))
		draw_string(ThemeDB.fallback_font, Vector2(300, 290), "FIM DO PROTÓTIPO", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color.WHITE)

	draw_string(ThemeDB.fallback_font, Vector2(24, 485), status_message, HORIZONTAL_ALIGNMENT_LEFT, 900, 14, Color.WHITE)
