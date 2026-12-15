extends Node2D

const PLAYER_START := Vector2(110, 430)
const TERMINAL_POSITION := Vector2(310, 340)
const RECORD_POSITIONS := [Vector2(320, 110), Vector2(510, 420)]
const EXIT_RECT := Rect2(850, 250, 24, 100)
const CHECKPOINT_POSITION := Vector2(110, 260)
const SPARK_RECT := Rect2(470, 270, 220, 34)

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
var checkpoint_active := false
var checkpoint_position := PLAYER_START
var entity_position := Vector2(690, 110)
var entity_patrol_origin := Vector2(690, 110)
var spark_clock := 0.0
var spark_state := 0 # 0 seguro, 1 aviso, 2 pulso ativo
var spark_state_time := 0.0
var journal_open := false
var record_texts := ["REGISTRO 01 // O complexo perdeu comunicação externa após uma sequência de reinicializações não autorizadas.", "REGISTRO 02 // A equipe de contenção recebeu ordem para manter o setor isolado. A ordem foi assinada depois do incidente."]
var status_message := "O complexo está sem energia. Encontre o terminal."
var prompt_message := "WASD / setas: mover | E: interagir | J: registros | F5: salvar | F9: carregar"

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
		if terminal_open:
			terminal_open = false
			player.set_physics_process(true)
		elif journal_open:
			journal_open = false
			player.set_physics_process(true)
		return

	if event.keycode == KEY_J and not terminal_open:
		journal_open = not journal_open
		player.set_physics_process(not journal_open)
		return

	if event.keycode == KEY_F5 and not terminal_open:
		_save_progress()
		return

	if event.keycode == KEY_F9 and not terminal_open:
		_load_progress()
		return

	if journal_open:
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

	if powered and not terminal_open and not journal_open:
		# Vigia: patrulha em sua área e só acelera quando o jogador se aproxima.
		var distance_to_player := player.global_position.distance_to(entity_position)
		if distance_to_player < 250.0:
			var chase_direction := (player.global_position - entity_position).normalized()
			entity_position += chase_direction * 72.0 * delta
		else:
			var patrol_target := entity_patrol_origin + Vector2(sin(Time.get_ticks_msec() / 1300.0) * 48.0, 0.0)
			entity_position = entity_position.move_toward(patrol_target, 24.0 * delta)
		if distance_to_player < 30.0 and not terminal_open:
			integrity = maxf(0.0, integrity - 14.0 * delta)
			if integrity <= 0.0:
				integrity = 55.0
				player.global_position = checkpoint_position
				status_message = "SINAL PERDIDO — retorno ao último checkpoint."

		# Faísca Errante: ameaça territorial com aviso visual antes do pulso.
		spark_clock += delta
		spark_state_time += delta
		if spark_state == 0 and spark_state_time >= 2.8:
			spark_state = 1
			spark_state_time = 0.0
		elif spark_state == 1 and spark_state_time >= 1.2:
			spark_state = 2
			spark_state_time = 0.0
		elif spark_state == 2 and spark_state_time >= 1.0:
			spark_state = 0
			spark_state_time = 0.0
		if spark_state == 2 and SPARK_RECT.grow(5.0).has_point(player.global_position):
			integrity = maxf(0.0, integrity - 10.0 * delta)
			if integrity <= 0.0:
				integrity = 55.0
				player.global_position = checkpoint_position
				status_message = "SOBRECARGA — retorno ao último checkpoint."
	
	for i in range(RECORD_POSITIONS.size()):
		if not records_found[i] and player.global_position.distance_to(RECORD_POSITIONS[i]) < 22.0:
			status_message = "Registro próximo. Pressione E para coletar."
			break

	if door_open and player.global_position.x > 910.0:
		finished = true
		status_message = "CONEXÃO LOCAL: 02 USUÁRIOS — FIM DO PROTÓTIPO."

	queue_redraw()

func _interact() -> void:
	if player.global_position.distance_to(CHECKPOINT_POSITION) < 38.0:
		checkpoint_active = true
		checkpoint_position = CHECKPOINT_POSITION
		_save_progress()
		status_message = "CHECKPOINT LOCAL ATIVADO. PROGRESSO SALVO."
		return

	if not terminal_solved and player.global_position.distance_to(TERMINAL_POSITION) < 58.0:
		terminal_open = true
		player.set_physics_process(false)
		terminal_input = ""
		status_message = "TERMINAL: digite 208 e pressione E para confirmar."
		return

	for i in range(RECORD_POSITIONS.size()):
		if not records_found[i] and player.global_position.distance_to(RECORD_POSITIONS[i]) < 28.0:
			records_found[i] = true
			_save_progress()
			status_message = "REGISTRO " + str(i + 1) + " coletado: pressione J para consultar."
			_check_exit()
			return

	if door_open:
		status_message = "A saída está liberada. Atravesse a porta."

func _submit_terminal() -> void:
	if terminal_input == "208":
		terminal_solved = true
		powered = true
		_save_progress()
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
		_save_progress()
		if is_instance_valid(door_body):
			door_body.queue_free()
		status_message = "OBJETIVOS concluídos. A saída foi liberada."

func _save_progress() -> void:
	var data := ConfigFile.new()
	data.set_value("progress", "player_x", player.global_position.x)
	data.set_value("progress", "player_y", player.global_position.y)
	data.set_value("progress", "records_found", records_found)
	data.set_value("progress", "terminal_solved", terminal_solved)
	data.set_value("progress", "powered", powered)
	data.set_value("progress", "door_open", door_open)
	data.set_value("progress", "integrity", integrity)
	data.set_value("progress", "checkpoint_active", checkpoint_active)
	data.set_value("progress", "checkpoint_x", checkpoint_position.x)
	data.set_value("progress", "checkpoint_y", checkpoint_position.y)
	var error := data.save("user://algorthomus_save.cfg")
	status_message = "PROGRESSO SALVO." if error == OK else "ERRO AO SALVAR: " + str(error)

func _load_progress() -> void:
	var data := ConfigFile.new()
	var error := data.load("user://algorthomus_save.cfg")
	if error != OK:
		status_message = "NENHUM SAVE ENCONTRADO. Ative um checkpoint ou use F5."
		return
	player.global_position = Vector2(data.get_value("progress", "player_x", PLAYER_START.x), data.get_value("progress", "player_y", PLAYER_START.y))
	var loaded_records: Array = data.get_value("progress", "records_found", [false, false])
	records_found = [bool(loaded_records[0]), bool(loaded_records[1])] if loaded_records.size() >= 2 else [false, false]
	terminal_solved = data.get_value("progress", "terminal_solved", false)
	powered = data.get_value("progress", "powered", false)
	door_open = data.get_value("progress", "door_open", false)
	integrity = data.get_value("progress", "integrity", 100.0)
	checkpoint_active = data.get_value("progress", "checkpoint_active", false)
	checkpoint_position = Vector2(data.get_value("progress", "checkpoint_x", PLAYER_START.x), data.get_value("progress", "checkpoint_y", PLAYER_START.y))
	terminal_open = false
	journal_open = false
	player.set_physics_process(true)
	if door_open and is_instance_valid(door_body):
		door_body.queue_free()
	elif not door_open and not is_instance_valid(door_body):
		door_body = _add_wall(EXIT_RECT)
	status_message = "PROGRESSO CARREGADO."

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
	entity_patrol_origin = entity_position
	spark_clock = 0.0
	spark_state = 0
	spark_state_time = 0.0
	checkpoint_active = false
	checkpoint_position = PLAYER_START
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

	# Ponto de checkpoint com estado visual inequívoco.
	draw_circle(CHECKPOINT_POSITION, 16.0, Color("#8feef2", 0.22))
	draw_circle(CHECKPOINT_POSITION, 8.0, Color("#8feef2") if checkpoint_active else Color("#766b9c"))
	draw_string(ThemeDB.fallback_font, CHECKPOINT_POSITION + Vector2(-35, 30), "CHECKPOINT", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#8feef2"))

	# Faixa da Faísca Errante: amarelo = aviso, vermelho = pulso ativo.
	var spark_color := Color("#e7bd63", 0.22) if spark_state == 0 else (Color("#ffca58", 0.55) if spark_state == 1 else Color("#ff557c", 0.72))
	draw_rect(SPARK_RECT, spark_color)
	draw_rect(SPARK_RECT, Color("#ffca58") if spark_state == 1 else Color("#ff557c"), false, 2.0)
	draw_string(ThemeDB.fallback_font, Vector2(SPARK_RECT.position.x, SPARK_RECT.position.y - 8), "FAISCA: " + ("AVISO" if spark_state == 1 else ("PULSO" if spark_state == 2 else "INATIVA")), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color.WHITE)

	if powered:
		draw_circle(entity_position, 17.0, Color("#ff557c"))
		draw_circle(entity_position + Vector2(-5, -3), 2.0, Color("#160b20"))
		draw_circle(entity_position + Vector2(5, -3), 2.0, Color("#160b20"))

	# HUD: cabeçalho, objetivos e integridade sempre legíveis.
	draw_rect(Rect2(0, 0, 960, 62), Color("#080812", 0.88))
	draw_rect(Rect2(0, 0, 960, 62), Color("#514878", 0.9), false, 1.0)
	draw_string(ThemeDB.fallback_font, Vector2(24, 25), "ALGORTHOMUS.EXE", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#b99cff"))
	draw_string(ThemeDB.fallback_font, Vector2(24, 46), "CAPÍTULO 01 // O PRIMEIRO CONTATO", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#8feef2"))
	draw_string(ThemeDB.fallback_font, Vector2(650, 24), "OBJETIVOS", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#b99cff"))
	var objective_terminal := "✓ Energia restaurada" if terminal_solved else "○ Restaurar energia"
	var objective_records := "✓ Registros 2/2" if records_found.count(true) == 2 else "○ Registros " + str(records_found.count(true)) + "/2"
	draw_string(ThemeDB.fallback_font, Vector2(650, 43), objective_terminal + "  |  " + objective_records, HORIZONTAL_ALIGNMENT_LEFT, 290, 10, Color.WHITE)

	draw_rect(Rect2(18, 465, 924, 58), Color("#080812", 0.9))
	draw_rect(Rect2(18, 465, 924, 58), Color("#514878", 0.8), false, 1.0)
	draw_string(ThemeDB.fallback_font, Vector2(32, 488), "INTEGRIDADE DIGITAL", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#8feef2"))
	draw_rect(Rect2(32, 497, 190, 10), Color("#282747"))
	var integrity_color := Color("#8feef2") if integrity > 60.0 else (Color("#ffca58") if integrity > 30.0 else Color("#ff557c"))
	draw_rect(Rect2(32, 497, 190.0 * clampf(integrity / 100.0, 0.0, 1.0), 10), integrity_color)
	draw_string(ThemeDB.fallback_font, Vector2(232, 507), str(roundi(integrity)) + "%", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, integrity_color)
	draw_string(ThemeDB.fallback_font, Vector2(330, 488), "REGISTROS: " + str(records_found.count(true)) + " / 2", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#8feef2"))
	draw_string(ThemeDB.fallback_font, Vector2(330, 508), "CHECKPOINT: " + ("ATIVO" if checkpoint_active else "INATIVO"), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#b99cff"))
	draw_string(ThemeDB.fallback_font, Vector2(570, 488), "WASD/SETAS: mover  |  E: interagir  |  J: arquivo", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color.WHITE)
	draw_string(ThemeDB.fallback_font, Vector2(570, 508), "F5: salvar  |  F9: carregar  |  B: chefe", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#c9c5ef"))

	if journal_open:
		draw_rect(Rect2(130, 95, 700, 350), Color("#090914", 0.97))
		draw_rect(Rect2(130, 95, 700, 350), Color("#8feef2"), false, 2.0)
		draw_string(ThemeDB.fallback_font, Vector2(165, 140), "ARQUIVO DE INCIDENTE // REGISTROS", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#8feef2"))
		for i in range(record_texts.size()):
			var record_status := record_texts[i] if records_found[i] else "REGISTRO " + str(i + 1) + " // DADOS CORROMPIDOS — AINDA NÃO COLETADO"
			draw_string(ThemeDB.fallback_font, Vector2(165, 205 + i * 85), record_status, HORIZONTAL_ALIGNMENT_LEFT, 620, 15, Color.WHITE)
		draw_string(ThemeDB.fallback_font, Vector2(165, 405), "J ou ESC: fechar arquivo", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#b99cff"))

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

	draw_string(ThemeDB.fallback_font, Vector2(24, 447), status_message, HORIZONTAL_ALIGNMENT_LEFT, 900, 13, Color.WHITE)
