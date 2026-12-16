extends Node2D

const PLAYER_START := Vector2(110, 430)
const TERMINAL_POSITION := Vector2(310, 340)
const RECORD_POSITIONS := [Vector2(320, 110), Vector2(510, 420)]
const EXIT_RECT := Rect2(850, 250, 24, 100)
const CHECKPOINT_POSITION := Vector2(110, 260)
const SPARK_RECT := Rect2(470, 270, 220, 34)
const SECURITY_DOOR_RECT := Rect2(400, 174, 24, 96)
const SECURITY_PANEL_POSITION := Vector2(360, 220)
const SPARK_BREAKER_POSITION := Vector2(720, 330)
const HIDE_SPOTS := [Rect2(270, 405, 42, 42), Rect2(700, 395, 42, 42)]
const VIGIA_SCENE: PackedScene = preload("res://scenes/vigia.tscn")
const FAISCA_SCENE: PackedScene = preload("res://scenes/faisca.tscn")
const TOUCH_CONTROLS_SCRIPT = preload("res://scripts/touch_controls.gd")

@onready var player: CharacterBody2D = $Player

var door_body: StaticBody2D
var security_door_body: StaticBody2D
var security_door_open := false
var spark_disabled := false
var hidden_spot_index := -1
var vigia_visual: Node2D
var faisca_visual: Node2D
var touch_controls: Node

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
var vigia_state := "PATRULHA"
var vigia_search_time := 0.0
var vigia_last_known_player_position := Vector2(690, 110)
var noise_position := Vector2.ZERO
var noise_time := 0.0
var spark_state := 0 # 0 repouso, 1 aviso, 2 pulso, 3 recuperação
var spark_state_time := 0.0
var journal_open := false
var record_texts := ["REGISTRO 01 // O complexo perdeu comunicação externa após uma sequência de reinicializações não autorizadas.", "REGISTRO 02 // A equipe de contenção recebeu ordem para manter o setor isolado. A ordem foi assinada depois do incidente."]
var status_message := "O complexo está sem energia. Encontre o terminal."
var prompt_message := "WASD / setas: mover | E: interagir | J: registros | F5: salvar | F9: carregar"

func _ready() -> void:
	_create_colliders()
	player.global_position = PLAYER_START
	vigia_visual = VIGIA_SCENE.instantiate() as Node2D
	vigia_visual.position = entity_position
	vigia_visual.visible = false
	add_child(vigia_visual)
	faisca_visual = FAISCA_SCENE.instantiate() as Node2D
	faisca_visual.position = SPARK_RECT.position
	add_child(faisca_visual)
	touch_controls = TOUCH_CONTROLS_SCRIPT.new()
	add_child(touch_controls)
	touch_controls.call("configure", player)
	touch_controls.connect("interact_pressed", _on_touch_interact)
	touch_controls.connect("submit_pressed", _on_touch_submit)
	touch_controls.connect("digit_pressed", _on_touch_digit)
	touch_controls.connect("backspace_pressed", _on_touch_backspace)
	touch_controls.connect("journal_pressed", _on_touch_journal)
	touch_controls.connect("close_pressed", _on_touch_close)
	queue_redraw()

func _create_colliders() -> void:
	for rect in wall_rects:
		_add_wall(rect)
	door_body = _add_wall(EXIT_RECT)
	security_door_body = _add_wall(SECURITY_DOOR_RECT)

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
	if event is InputEventJoypadButton:
		if not event.pressed:
			return
		if terminal_open:
			match event.button_index:
				JOY_BUTTON_A:
					_submit_terminal()
				JOY_BUTTON_B:
					_on_touch_backspace()
				JOY_BUTTON_START:
					_on_touch_close()
				JOY_BUTTON_DPAD_UP:
					_on_touch_digit("2")
				JOY_BUTTON_DPAD_DOWN:
					_on_touch_digit("0")
				JOY_BUTTON_DPAD_RIGHT:
					_on_touch_digit("8")
			return
		match event.button_index:
			JOY_BUTTON_A:
				_on_touch_interact()
			JOY_BUTTON_B:
				_on_touch_close()
			JOY_BUTTON_X:
				if not journal_open:
					get_tree().change_scene_to_file("res://scenes/battle_arena.tscn")
			JOY_BUTTON_Y:
				_on_touch_journal()
			JOY_BUTTON_START:
				_on_touch_close()
		return

	if not event is InputEventKey or not event.pressed or event.echo:
		return

	if event.keycode == KEY_ESCAPE:
		if terminal_open:
			terminal_open = false
			player.call("clear_touch_directions")
			player.set_physics_process(hidden_spot_index < 0)
		elif journal_open:
			journal_open = false
			player.call("clear_touch_directions")
			player.set_physics_process(hidden_spot_index < 0)
		return

	if event.keycode == KEY_J and not terminal_open:
		journal_open = not journal_open
		player.call("clear_touch_directions")
		player.set_physics_process(not journal_open and hidden_spot_index < 0)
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
	if is_instance_valid(touch_controls):
		touch_controls.call("set_terminal_mode", terminal_open)
	if finished:
		queue_redraw()
		return

	if powered and not terminal_open and not journal_open:
		_update_vigia(delta)
		_update_faisca(delta)


	for i in range(RECORD_POSITIONS.size()):
		if not records_found[i] and player.global_position.distance_to(RECORD_POSITIONS[i]) < 22.0:
			status_message = "Registro próximo. Pressione E para coletar."
			break

	if door_open and player.global_position.x > 910.0:
		finished = true
		status_message = "CONEXÃO LOCAL: 02 USUÁRIOS — FIM DO PROTÓTIPO."

	queue_redraw()

func _on_touch_interact() -> void:
	if finished:
		return
	if terminal_open:
		_submit_terminal()
	else:
		_interact()

func _on_touch_submit() -> void:
	if terminal_open:
		_submit_terminal()

func _on_touch_digit(value: String) -> void:
	if terminal_open and terminal_input.length() < 3:
		terminal_input += value
		status_message = "Sequência: " + terminal_input + "  |  OK: confirmar"
		queue_redraw()

func _on_touch_backspace() -> void:
	if terminal_open:
		terminal_input = terminal_input.left(maxi(0, terminal_input.length() - 1))
		queue_redraw()

func _on_touch_journal() -> void:
	if terminal_open:
		return
	journal_open = not journal_open
	player.call("clear_touch_directions")
	player.set_physics_process(not journal_open and hidden_spot_index < 0)
	queue_redraw()

func _on_touch_close() -> void:
	if terminal_open:
		terminal_open = false
	elif journal_open:
		journal_open = false
	player.call("clear_touch_directions")
	player.set_physics_process(not terminal_open and not journal_open and hidden_spot_index < 0)
	queue_redraw()

func _update_vigia(delta: float) -> void:
	var distance_to_player := player.global_position.distance_to(entity_position)
	var has_line_of_sight := _vigia_can_see_player()
	var heard_noise := noise_time > 0.0 and entity_position.distance_to(noise_position) < 500.0

	if noise_time > 0.0:
		noise_time = maxf(0.0, noise_time - delta)

	if has_line_of_sight and distance_to_player < 190.0:
		vigia_last_known_player_position = player.global_position
		vigia_state = "PERSEGUIÇÃO"
		vigia_search_time = 2.8
	elif heard_noise and vigia_state != "PERSEGUIÇÃO":
		vigia_state = "INVESTIGAÇÃO"
		vigia_search_time = 2.4
	elif vigia_state == "PERSEGUIÇÃO":
		vigia_state = "BUSCA"
		vigia_search_time = 2.2
	elif vigia_state == "BUSCA" or vigia_state == "INVESTIGAÇÃO":
		vigia_search_time -= delta
		if vigia_search_time <= 0.0:
			vigia_state = "RETORNO"

	var target := entity_patrol_origin
	var move_speed := 25.0
	match vigia_state:
		"PERSEGUIÇÃO":
			target = player.global_position
			move_speed = 76.0
		"INVESTIGAÇÃO":
			target = noise_position
			move_speed = 52.0
		"BUSCA":
			target = vigia_last_known_player_position
			move_speed = 36.0
		"RETORNO":
			target = entity_patrol_origin
			move_speed = 48.0
			if entity_position.distance_to(entity_patrol_origin) < 8.0:
				vigia_state = "PATRULHA"
		_:
			target = entity_patrol_origin + Vector2(sin(Time.get_ticks_msec() / 1250.0) * 52.0, 0.0)

	var step := entity_position.move_toward(target, move_speed * delta)
	if not _vigia_position_blocked(step):
		entity_position = step
	else:
		# Procura um pequeno desvio lateral em vez de atravessar paredes.
		for offset in [Vector2(0, -24), Vector2(0, 24), Vector2(-24, 0), Vector2(24, 0)]:
			var alternative := entity_position.move_toward(target, move_speed * delta) + offset
			if not _vigia_position_blocked(alternative):
				entity_position = alternative
				break

	vigia_visual.position = entity_position
	vigia_visual.visible = true
	vigia_visual.call("set_behavior_state", vigia_state)
	if distance_to_player < 30.0 and vigia_state == "PERSEGUIÇÃO":
		_apply_integrity_damage(12.0 * delta, "O VIGIA INTERCEPTOU VOCÊ")

func _vigia_can_see_player() -> bool:
	if hidden_spot_index >= 0:
		return false
	if entity_position.distance_to(player.global_position) > 190.0:
		return false
	for wall in wall_rects:
		if wall.intersects_segment(entity_position, player.global_position):
			return false
	if not security_door_open and SECURITY_DOOR_RECT.intersects_segment(entity_position, player.global_position):
		return false
	return true

func _vigia_position_blocked(point: Vector2) -> bool:
	for wall in wall_rects:
		if wall.grow(15.0).has_point(point):
			return true
	if not security_door_open and SECURITY_DOOR_RECT.grow(15.0).has_point(point):
		return true
	return false

func _emit_noise(at_position: Vector2, duration: float = 2.5) -> void:
	noise_position = at_position
	noise_time = duration

func _update_faisca(delta: float) -> void:
	if spark_disabled:
		spark_state = 0
		spark_state_time = 0.0
		faisca_visual.call("set_state", 0)
		return
	spark_state_time += delta
	match spark_state:
		0: # repouso
			if spark_state_time >= 2.8:
				spark_state = 1
				spark_state_time = 0.0
		1: # aviso legível antes do pulso
			if spark_state_time >= 1.4:
				spark_state = 2
				spark_state_time = 0.0
		2: # pulso
			if spark_state_time >= 0.85:
				spark_state = 3
				spark_state_time = 0.0
		3: # recuperação; a área deixa de causar dano
			if spark_state_time >= 2.4:
				spark_state = 0
				spark_state_time = 0.0

	faisca_visual.call("set_state", spark_state)
	if spark_state == 2 and SPARK_RECT.grow(5.0).has_point(player.global_position):
		_apply_integrity_damage(10.0 * delta, "SOBRECARGA — afaste-se da faixa elétrica")

func _apply_integrity_damage(amount: float, message: String) -> void:
	integrity = maxf(0.0, integrity - amount)
	if integrity <= 0.0:
		integrity = 55.0
		player.global_position = checkpoint_position
		entity_position = entity_patrol_origin
		vigia_state = "PATRULHA"
		status_message = "SINAL PERDIDO — retorno ao último checkpoint."
	else:
		status_message = message

func _interact() -> void:
	if hidden_spot_index >= 0:
		hidden_spot_index = -1
		player.set_physics_process(true)
		status_message = "VOCÊ SAIU DO ESCONDERIJO."
		return

	for i in range(HIDE_SPOTS.size()):
		var hide_rect: Rect2 = HIDE_SPOTS[i]
		if hide_rect.grow(22.0).has_point(player.global_position):
			hidden_spot_index = i
			player.set_physics_process(false)
			status_message = "ESCONDIDO. O Vigia não consegue ver você. Pressione E para sair."
			return

	if player.global_position.distance_to(SECURITY_PANEL_POSITION) < 48.0:
		if not powered:
			status_message = "PORTA CORTA-FOGO: energia necessária para liberar o painel."
			return
		if security_door_open:
			security_door_open = false
			security_door_body = _add_wall(SECURITY_DOOR_RECT)
			_emit_noise(SECURITY_PANEL_POSITION, 3.5)
			_save_progress()
			status_message = "PORTA CORTA-FOGO FECHADA."
		else:
			security_door_open = true
			if is_instance_valid(security_door_body):
				security_door_body.queue_free()
			_emit_noise(SECURITY_PANEL_POSITION, 3.5)
			_save_progress()
			status_message = "PORTA CORTA-FOGO ABERTA. O ruído chamou atenção."
		return

	if player.global_position.distance_to(SPARK_BREAKER_POSITION) < 46.0:
		if not powered:
			status_message = "DISJUNTOR AUXILIAR: restaure a energia primeiro."
			return
		if spark_disabled:
			status_message = "O circuito da Faísca já está isolado."
			return
		spark_disabled = true
		spark_state = 0
		spark_state_time = 0.0
		faisca_visual.call("set_state", 0)
		_emit_noise(SPARK_BREAKER_POSITION, 3.5)
		_save_progress()
		status_message = "CIRCUITO ISOLADO. A Faísca Errante foi neutralizada."
		return

	if player.global_position.distance_to(CHECKPOINT_POSITION) < 38.0:
		checkpoint_active = true
		checkpoint_position = CHECKPOINT_POSITION
		_emit_noise(player.global_position, 3.0)
		_save_progress()
		status_message = "CHECKPOINT LOCAL ATIVADO. PROGRESSO SALVO."
		return

	if not terminal_solved and player.global_position.distance_to(TERMINAL_POSITION) < 58.0:
		terminal_open = true
		player.call("clear_touch_directions")
		player.set_physics_process(false)
		terminal_input = ""
		status_message = "TERMINAL: digite 208 e pressione E para confirmar."
		return

	for i in range(RECORD_POSITIONS.size()):
		if not records_found[i] and player.global_position.distance_to(RECORD_POSITIONS[i]) < 28.0:
			records_found[i] = true
			_emit_noise(player.global_position, 2.0)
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
		_emit_noise(TERMINAL_POSITION, 4.0)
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
	data.set_value("progress", "security_door_open", security_door_open)
	data.set_value("progress", "spark_disabled", spark_disabled)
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
	security_door_open = data.get_value("progress", "security_door_open", false)
	spark_disabled = data.get_value("progress", "spark_disabled", false)
	integrity = data.get_value("progress", "integrity", 100.0)
	checkpoint_active = data.get_value("progress", "checkpoint_active", false)
	checkpoint_position = Vector2(data.get_value("progress", "checkpoint_x", PLAYER_START.x), data.get_value("progress", "checkpoint_y", PLAYER_START.y))
	terminal_open = false
	journal_open = false
	player.call("clear_touch_directions")
	hidden_spot_index = -1
	player.set_physics_process(true)
	if security_door_open and is_instance_valid(security_door_body):
		security_door_body.queue_free()
	elif not security_door_open and not is_instance_valid(security_door_body):
		security_door_body = _add_wall(SECURITY_DOOR_RECT)
	vigia_state = "PATRULHA"
	vigia_search_time = 0.0
	vigia_last_known_player_position = entity_patrol_origin
	noise_time = 0.0
	vigia_visual.position = entity_position
	vigia_visual.visible = powered
	vigia_visual.call("set_behavior_state", "PATRULHA")
	faisca_visual.call("set_state", 0 if spark_disabled else spark_state)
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
	hidden_spot_index = -1
	security_door_open = false
	spark_disabled = false
	if is_instance_valid(security_door_body):
		security_door_body.queue_free()
	security_door_body = _add_wall(SECURITY_DOOR_RECT)
	entity_position = Vector2(690, 110)
	entity_patrol_origin = entity_position
	vigia_state = "PATRULHA"
	vigia_search_time = 0.0
	vigia_last_known_player_position = entity_patrol_origin
	noise_position = Vector2.ZERO
	noise_time = 0.0
	vigia_visual.position = entity_position
	vigia_visual.visible = false
	vigia_visual.call("set_behavior_state", "PATRULHA")
	faisca_visual.call("set_state", 0)
	spark_state = 0
	spark_state_time = 0.0
	checkpoint_active = false
	checkpoint_position = PLAYER_START
	status_message = "O complexo está sem energia. Encontre o terminal."
	queue_redraw()

func _draw_environment_details() -> void:
	# Recepção: balcão, monitor e arquivo de atendimento.
	draw_rect(Rect2(55, 300, 112, 28), Color("#393653"))
	draw_rect(Rect2(68, 286, 34, 14), Color("#66608c"))
	draw_rect(Rect2(74, 289, 22, 8), Color("#65e5ed", 0.75))
	draw_rect(Rect2(48, 350, 54, 22), Color("#282640"))
	draw_line(Vector2(48, 350), Vector2(102, 350), Color("#8179aa"), 2.0)

	# Arquivo técnico: estantes modulares com etiquetas frias.
	for shelf_y in [135.0, 185.0, 235.0]:
		draw_rect(Rect2(258, shelf_y, 112, 12), Color("#37324f"))
		for book_x in range(264, 365, 18):
			draw_rect(Rect2(book_x, shelf_y - 13, 10, 13), Color("#70618f") if int(book_x) % 2 == 0 else Color("#426477"))
		draw_line(Vector2(258, shelf_y + 13), Vector2(370, shelf_y + 13), Color("#8b7ab4"), 1.0)

	# Sala de energia: gerador, conduítes e luz de alerta.
	draw_rect(Rect2(450, 120, 92, 70), Color("#302b49"))
	draw_rect(Rect2(460, 130, 72, 38), Color("#111a2a"), false, 2.0)
	for cable_y in [205.0, 217.0, 229.0]:
		draw_line(Vector2(440, cable_y), Vector2(565, cable_y), Color("#5d4e83"), 3.0)
	var pulse := 0.55 + 0.35 * sin(Time.get_ticks_msec() / 420.0)
	draw_circle(Vector2(520, 145), 5.0, Color(0.45, 0.9, 0.95, pulse))
	draw_rect(Rect2(548, 125, 12, 42), Color("#5b456d"))

	# Laboratório: vidro de contenção, consoles e marcação de segurança.
	draw_rect(Rect2(635, 115, 94, 118), Color("#26364b", 0.7), false, 3.0)
	draw_line(Vector2(682, 118), Vector2(682, 230), Color("#65e5ed", 0.55), 2.0)
	draw_line(Vector2(638, 174), Vector2(726, 174), Color("#65e5ed", 0.35), 1.0)
	draw_rect(Rect2(785, 130, 92, 34), Color("#302b49"))
	draw_rect(Rect2(795, 138, 24, 12), Color("#65e5ed", 0.7))
	draw_rect(Rect2(826, 138, 42, 12), Color("#a58cff", 0.7))
	for stripe_x in range(640, 720, 20):
		draw_line(Vector2(stripe_x, 245), Vector2(stripe_x + 10, 245), Color("#ffca58", 0.75), 4.0)

	# Luzes de emergência: pulsação visual suave, sem flashes rápidos.
	var emergency_alpha := 0.35 + 0.18 * sin(Time.get_ticks_msec() / 900.0)
	draw_circle(Vector2(190, 70), 5.0, Color(1.0, 0.35, 0.48, emergency_alpha))
	draw_circle(Vector2(570, 70), 5.0, Color(1.0, 0.35, 0.48, emergency_alpha))
	draw_circle(Vector2(900, 70), 5.0, Color(1.0, 0.35, 0.48, emergency_alpha))

func _draw() -> void:
	draw_rect(Rect2(0, 0, 960, 540), Color("#101020"))
	# Pisos por setor: a leitura espacial não depende apenas dos rótulos.
	draw_rect(Rect2(25, 25, 184, 488), Color("#17182b"))
	draw_rect(Rect2(235, 25, 164, 488), Color("#1b1930"))
	draw_rect(Rect2(425, 25, 164, 488), Color("#171d31"))
	draw_rect(Rect2(615, 25, 320, 488), Color("#1c1930"))
	for x in range(24, 960, 48):
		draw_line(Vector2(x, 24), Vector2(x, 516), Color("#252544"), 1.0)
	for y in range(24, 540, 48):
		draw_line(Vector2(24, y), Vector2(936, y), Color("#252544"), 1.0)

	for rect in wall_rects:
		draw_rect(rect, Color("#282747"))

	_draw_environment_details()

	draw_rect(Rect2(TERMINAL_POSITION - Vector2(21, 21), Vector2(42, 42)), Color("#4e4777"))
	draw_rect(Rect2(TERMINAL_POSITION - Vector2(12, 12), Vector2(24, 7)), Color("#65e5ed") if terminal_solved else Color("#a58cff"))
	draw_string(ThemeDB.fallback_font, TERMINAL_POSITION + Vector2(-28, 40), "TERMINAL", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#c9c5ef"))

	for i in range(RECORD_POSITIONS.size()):
		if not records_found[i]:
			draw_circle(RECORD_POSITIONS[i], 14.0, Color("#65e5ed", 0.20))
			draw_circle(RECORD_POSITIONS[i], 7.0, Color("#65e5ed"))

	draw_rect(EXIT_RECT, Color("#65e5ed") if door_open else Color("#6b3d75"))
	# Porta corta-fogo e painel de controle.
	draw_rect(SECURITY_DOOR_RECT, Color("#65e5ed", 0.18) if security_door_open else Color("#9b5575"))
	draw_rect(Rect2(SECURITY_PANEL_POSITION - Vector2(8, 8), Vector2(16, 16)), Color("#65e5ed") if powered else Color("#6b3d75"))
	draw_string(ThemeDB.fallback_font, SECURITY_PANEL_POSITION + Vector2(-30, 24), "PORTA", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#c9c5ef"))
	# Sinalização simples das salas para orientar o jogador.
	draw_string(ThemeDB.fallback_font, Vector2(48, 390), "RECEPÇÃO", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#77749e"))
	draw_string(ThemeDB.fallback_font, Vector2(260, 82), "ARQUIVO TÉCNICO", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#77749e"))
	draw_string(ThemeDB.fallback_font, Vector2(445, 82), "SALA DE ENERGIA", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#77749e"))
	draw_string(ThemeDB.fallback_font, Vector2(635, 380), "LABORATÓRIO", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#77749e"))
	# Disjuntor auxiliar que neutraliza a Faísca após restaurar energia.
	draw_rect(Rect2(SPARK_BREAKER_POSITION - Vector2(10, 12), Vector2(20, 24)), Color("#65e5ed") if spark_disabled else Color("#a58cff"))
	draw_rect(Rect2(SPARK_BREAKER_POSITION - Vector2(10, 12), Vector2(20, 24)), Color("#d7d0f4"), false, 1.5)
	draw_string(ThemeDB.fallback_font, SPARK_BREAKER_POSITION + Vector2(-38, 25), "DISJUNTOR", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#c9c5ef"))
	# Armários de esconderijo.
	for i in range(HIDE_SPOTS.size()):
		var hide_rect: Rect2 = HIDE_SPOTS[i]
		draw_rect(hide_rect, Color("#514878"))
		draw_rect(hide_rect, Color("#a58cff"), false, 2.0)
		draw_line(hide_rect.position + Vector2(21, 5), hide_rect.position + Vector2(21, 37), Color("#8feef2"), 2.0)
		if hidden_spot_index == i:
			draw_circle(hide_rect.position + Vector2(21, 21), 4.0, Color("#8feef2"))

	# Ponto de checkpoint com estado visual inequívoco.
	draw_circle(CHECKPOINT_POSITION, 16.0, Color("#8feef2", 0.22))
	draw_circle(CHECKPOINT_POSITION, 8.0, Color("#8feef2") if checkpoint_active else Color("#766b9c"))
	draw_string(ThemeDB.fallback_font, CHECKPOINT_POSITION + Vector2(-35, 30), "CHECKPOINT", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#8feef2"))

	# HUD: cabeçalho, objetivos e integridade sempre legíveis.
	draw_rect(Rect2(0, 0, 960, 62), Color("#080812", 0.88))
	draw_rect(Rect2(0, 0, 960, 62), Color("#514878", 0.9), false, 1.0)
	draw_string(ThemeDB.fallback_font, Vector2(24, 25), "ALGORTHOMUS.EXE", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#b99cff"))
	draw_string(ThemeDB.fallback_font, Vector2(24, 46), "CAPÍTULO 01 // O PRIMEIRO CONTATO", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#8feef2"))
	draw_string(ThemeDB.fallback_font, Vector2(650, 24), "OBJETIVOS", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#b99cff"))
	var objective_terminal := "ENERGIA ✓" if terminal_solved else "ENERGIA ○"
	var objective_records := "REGISTROS " + str(records_found.count(true)) + "/2"
	var objective_spark := "FAÍSCA ✓" if spark_disabled else "FAÍSCA ○"
	draw_string(ThemeDB.fallback_font, Vector2(650, 43), objective_terminal + " | " + objective_records + " | " + objective_spark, HORIZONTAL_ALIGNMENT_LEFT, 290, 10, Color.WHITE)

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
	draw_string(ThemeDB.fallback_font, Vector2(24, 80), "VIGIA: " + vigia_state + (" | OCULTO" if hidden_spot_index >= 0 else ""), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#ffca58") if vigia_state != "PATRULHA" else Color("#8feef2"))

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
