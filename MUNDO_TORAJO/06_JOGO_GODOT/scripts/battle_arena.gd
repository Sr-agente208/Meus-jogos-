extends Node2D
## Primeiro encontro por turnos: Protocolo de Contenção C-01.
## Arena inteiramente 2D; comandos por teclado e sem limite de tempo.

enum Phase { VALVES, OVERLOAD, STABILIZE, VICTORY }
enum Command { ANALYZE, ACTION, DEFEND, SYNC }

var phase: Phase = Phase.VALVES
var integrity := 100
var boss_integrity := 3
var sync_charge := 0
var defended := false
var turn := 1
var message := "C-01 iniciou o protocolo. Pressione 1 ou A para ANALISAR."
var hint := "A pressão mais baixa deve ser estabilizada primeiro."
var selected_valve := -1
var phase_turn := 0

const COMMANDS := ["1 ANALISAR", "2 AÇÃO", "3 DEFENDER", "4 SINCRONIZAR"]
const VALVE_ORDER := [1, 0, 2] # ordem didática definida pelo painel da arena

func _ready() -> void:
	queue_redraw()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventJoypadButton:
		if not event.pressed:
			return
		if phase == Phase.VICTORY:
			if event.button_index == JOY_BUTTON_A or event.button_index == JOY_BUTTON_START:
				_return_to_exploration()
			return
		match event.button_index:
			JOY_BUTTON_A:
				_resolve_command(Command.ANALYZE)
			JOY_BUTTON_X:
				_resolve_command(Command.ACTION)
			JOY_BUTTON_B:
				_resolve_command(Command.DEFEND)
			JOY_BUTTON_Y:
				_resolve_command(Command.SYNC)
		return
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	if event.keycode == KEY_ESCAPE:
		_return_to_exploration()
		return
	if phase == Phase.VICTORY:
		if event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:
			_return_to_exploration()
		return
	var command := -1
	match event.keycode:
		KEY_1: command = Command.ANALYZE
		KEY_2: command = Command.ACTION
		KEY_3: command = Command.DEFEND
		KEY_4: command = Command.SYNC
	if command >= 0:
		_resolve_command(command)

func _resolve_command(command: int) -> void:
	defended = false
	match phase:
		Phase.VALVES:
			_resolve_valves(command)
		Phase.OVERLOAD:
			_resolve_overload(command)
		Phase.STABILIZE:
			_resolve_stabilize(command)
	turn += 1
	queue_redraw()

func _resolve_valves(command: int) -> void:
	if command == Command.ANALYZE:
		message = "ANÁLISE: a válvula central (símbolo II) tem a menor pressão."
		hint = "Use AÇÃO para selecionar a válvula II."
		sync_charge = mini(sync_charge + 1, 3)
	elif command == Command.ACTION:
		boss_integrity -= 1
		phase = Phase.OVERLOAD
		phase_turn = 0
		message = "Válvula II estabilizada. C-01 ativou a sobrecarga!"
		hint = "O circuito superior está piscando. DEFENDER reduz o pulso."
	else:
		message = "O painel ainda precisa ser analisado antes da seleção."
		hint = "ANALISAR revela a pista; AÇÃO executa a escolha."

func _resolve_overload(command: int) -> void:
	phase_turn += 1
	if command == Command.DEFEND:
		defended = true
		integrity = mini(integrity + 4, 100)
		message = "DEFESA ativa. O pulso foi absorvido com segurança."
		hint = "Agora use ANALISAR para identificar o circuito instável."
	elif command == Command.ANALYZE:
		sync_charge = mini(sync_charge + 1, 3)
		message = "ANÁLISE: circuito superior instável; o inferior está seguro."
		hint = "Use AÇÃO para isolar o circuito superior."
	elif command == Command.ACTION:
		boss_integrity -= 1
		phase = Phase.STABILIZE
		message = "Circuito isolado. A contenção está quase estável."
		hint = "SINCRONIZAR conclui a sequência. Você já viu as pistas."
	else:
		message = "SINCRONIZAÇÃO prematura. Leia o aviso do circuito primeiro."
		hint = "ANALISAR identifica o circuito; DEFENDER protege do pulso."

func _resolve_stabilize(command: int) -> void:
	if command == Command.ANALYZE:
		sync_charge = mini(sync_charge + 1, 3)
		message = "ANÁLISE: os três indicadores estão alinhados."
		hint = "Use SINCRONIZAR para encerrar o protocolo."
	elif command == Command.SYNC and sync_charge >= 1:
		boss_integrity = 0
		phase = Phase.VICTORY
		message = "PROTOCOLO C-01 ESTABILIZADO. ACESSO LIBERADO."
		hint = "Pressione ENTER para retornar à exploração."
	else:
		message = "A sequência ainda não está pronta."
		hint = "ANALISAR confirma o alinhamento; depois SINCRONIZAR."

func _return_to_exploration() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _draw() -> void:
	draw_rect(Rect2(0, 0, 960, 540), Color("#080914"))
	for x in range(0, 960, 48):
		draw_line(Vector2(x, 0), Vector2(x, 540), Color("#17172f"), 1.0)
	for y in range(0, 540, 48):
		draw_line(Vector2(0, y), Vector2(960, y), Color("#17172f"), 1.0)
	draw_rect(Rect2(40, 45, 880, 340), Color("#17152d"))
	draw_rect(Rect2(40, 45, 880, 340), Color("#8d69e8"), false, 2.0)
	draw_string(ThemeDB.fallback_font, Vector2(70, 85), "CAPÍTULO 01 // PROTOCOLO DE CONTENÇÃO C-01", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color("#b99cff"))
	draw_string(ThemeDB.fallback_font, Vector2(110, 210), "OPERADOR", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#8feef2"))
	draw_circle(Vector2(175, 265), 34, Color("#a98cff"))
	draw_rect(Rect2(650, 225, 150, 100), Color("#31264f"))
	draw_rect(Rect2(650, 225, 150, 100), Color("#ff557c"), false, 2.0)
	draw_string(ThemeDB.fallback_font, Vector2(665, 270), "C-01", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#ff8ca5"))
	draw_string(ThemeDB.fallback_font, Vector2(650, 350), "INTEGRIDADE: " + str(boss_integrity) + " / 3", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color.WHITE)
	draw_string(ThemeDB.fallback_font, Vector2(70, 350), "INTEGRIDADE DIGITAL: " + str(integrity) + "%", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#8feef2"))
	draw_rect(Rect2(40, 405, 880, 110), Color("#090a18"))
	draw_string(ThemeDB.fallback_font, Vector2(65, 435), message, HORIZONTAL_ALIGNMENT_LEFT, 820, 16, Color.WHITE)
	draw_string(ThemeDB.fallback_font, Vector2(65, 465), hint, HORIZONTAL_ALIGNMENT_LEFT, 820, 14, Color("#8feef2"))
	var command_text := "     ".join(COMMANDS) + "   |   CONTROLE: A analisar  X ação  B defender  Y sincronizar"
	draw_string(ThemeDB.fallback_font, Vector2(65, 495), command_text, HORIZONTAL_ALIGNMENT_LEFT, 830, 13, Color("#b99cff"))
	if phase == Phase.VICTORY:
		draw_rect(Rect2(0, 0, 960, 540), Color("#03040b", 0.55))
		draw_string(ThemeDB.fallback_font, Vector2(250, 250), "CONTENÇÃO ESTABILIZADA", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#8feef2"))
		draw_string(ThemeDB.fallback_font, Vector2(275, 285), "A/ENTER: retornar  |  B/ESC: sair", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.WHITE)
