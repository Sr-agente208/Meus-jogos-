extends Node2D
## Primeiro encontro por turnos: Protocolo de Contenção C-01.
## Arena inteiramente 2D; comandos por teclado e sem limite de tempo.

enum Phase { VALVES, OVERLOAD, STABILIZE, VICTORY }
enum Command { ANALYZE, ACTION, DEFEND, SYNC }

var phase: Phase = Phase.VALVES
var integrity := 100
var boss_integrity := 3
var sync_charge := 0
var valve_analyzed := false
var overload_analyzed := false
var overload_defended := false
var stabilize_analyzed := false
var turn := 1
var message := "C-01 iniciou o protocolo. Pressione 1 ou A para ANALISAR."
var hint := "Leia a pista antes de executar uma ação."
var defended := false

const COMMANDS := ["1 ANALISAR", "2 AÇÃO", "3 DEFENDER", "4 SINCRONIZAR"]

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
		valve_analyzed = true
		sync_charge = mini(sync_charge + 1, 3)
		message = "ANÁLISE: a válvula central (símbolo II) tem a menor pressão."
		hint = "A pista foi registrada. Use AÇÃO para estabilizar a válvula II."
	elif command == Command.ACTION and valve_analyzed:
		boss_integrity = 2
		phase = Phase.OVERLOAD
		overload_analyzed = false
		overload_defended = false
		message = "VÁLVULA II ESTABILIZADA. C-01 iniciou uma sobrecarga!"
		hint = "A próxima fase exige identificar o circuito e se proteger do pulso."
	else:
		message = "AÇÃO BLOQUEADA: ainda falta identificar a válvula correta."
		hint = "Use ANALISAR. A pista informa o símbolo II."

func _resolve_overload(command: int) -> void:
	if command == Command.ANALYZE:
		overload_analyzed = true
		message = "ANÁLISE: circuito superior instável. Pulso de energia iminente."
		hint = "DEFENDER agora absorve o pulso; depois será possível isolar o circuito."
	elif command == Command.DEFEND:
		overload_defended = true
		defended = true
		integrity = mini(integrity + 4, 100)
		message = "DEFESA ATIVA. O pulso foi absorvido; o circuito ficou exposto."
		hint = "Use AÇÃO para isolar o circuito superior."
	elif command == Command.ACTION and overload_analyzed and overload_defended:
		boss_integrity = 1
		phase = Phase.STABILIZE
		stabilize_analyzed = false
		message = "CIRCUITO ISOLADO. A contenção está quase estável."
		hint = "Analise os três indicadores e então use SINCRONIZAR."
	elif command == Command.ACTION and overload_analyzed and not overload_defended:
		integrity = maxi(0, integrity - 18)
		message = "SOBRECARGA! Você tentou isolar o circuito sem se proteger."
		hint = "A integridade caiu. Use DEFENDER antes de tentar AÇÃO novamente."
	else:
		message = "COMANDO NÃO CONFIRMADO. A sequência da sobrecarga ainda não foi preparada."
		hint = "ANALISAR identifica o circuito; DEFENDER absorve o pulso."

func _resolve_stabilize(command: int) -> void:
	if command == Command.ANALYZE:
		stabilize_analyzed = true
		sync_charge = mini(sync_charge + 1, 3)
		message = "ANÁLISE: os três indicadores estão alinhados e a matriz está estável."
		hint = "A sequência está pronta. Use SINCRONIZAR para concluir."
	elif command == Command.SYNC and stabilize_analyzed:
		boss_integrity = 0
		phase = Phase.VICTORY
		message = "PROTOCOLO C-01 ESTABILIZADO. ACESSO LIBERADO."
		hint = "Pressione A/ENTER para retornar à exploração."
	else:
		message = "SINCRONIZAÇÃO BLOQUEADA: a matriz ainda não foi analisada."
		hint = "Use ANALISAR para confirmar os três indicadores."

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
	# Painel de cenário muda conforme a mecânica da fase atual.
	match phase:
		Phase.VALVES:
			draw_string(ThemeDB.fallback_font, Vector2(300, 145), "PRESSÃO // VÁLVULAS", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#b99cff"))
			for i in range(3):
				var gauge_x := 350.0 + float(i) * 105.0
				draw_circle(Vector2(gauge_x, 235), 30, Color("#262345"))
				draw_arc(Vector2(gauge_x, 235), 24, 0.0, TAU * (0.35 + float(i) * 0.2), 32, Color("#8feef2") if i == 1 else Color("#746b9c"), 4.0)
				draw_string(ThemeDB.fallback_font, Vector2(gauge_x - 7, 290), "I" if i == 0 else ("II" if i == 1 else "III"), HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color.WHITE)
		Phase.OVERLOAD:
			draw_string(ThemeDB.fallback_font, Vector2(300, 145), "SOBRECARGA // CIRCUITO SUPERIOR", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#ff8ca5"))
			for i in range(4):
				var circuit_y := 195.0 + float(i) * 42.0
				draw_line(Vector2(310, circuit_y), Vector2(560, circuit_y), Color("#ff557c") if i == 0 else Color("#4d4773"), 5.0)
				draw_circle(Vector2(435, circuit_y), 8, Color("#ff8ca5") if i == 0 else Color("#55506f"))
			draw_string(ThemeDB.fallback_font, Vector2(330, 375), "PULSO IMINENTE" if overload_analyzed and not overload_defended else ("PULSO ABSORVIDO" if overload_defended else "ANALISE O CIRCUITO"), HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#ff8ca5"))
		Phase.STABILIZE:
			draw_string(ThemeDB.fallback_font, Vector2(300, 145), "MATRIZ // SINCRONIZAÇÃO", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#8feef2"))
			for i in range(3):
				var indicator_color := Color("#8feef2") if stabilize_analyzed else Color("#4d4773")
				draw_rect(Rect2(335 + i * 82, 220, 52, 52), indicator_color, false, 3.0)
				draw_line(Vector2(345 + i * 82, 246), Vector2(377 + i * 82, 246), indicator_color, 3.0)
				draw_line(Vector2(361 + i * 82, 230), Vector2(361 + i * 82, 262), indicator_color, 3.0)
	draw_rect(Rect2(650, 225, 150, 100), Color("#31264f"))
	draw_rect(Rect2(650, 225, 150, 100), Color("#ff557c"), false, 2.0)
	draw_string(ThemeDB.fallback_font, Vector2(665, 270), "C-01", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#ff8ca5"))
	draw_string(ThemeDB.fallback_font, Vector2(650, 350), "ESTÁGIO: " + str(3 - boss_integrity) + " / 3", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color.WHITE)
	draw_string(ThemeDB.fallback_font, Vector2(70, 350), "INTEGRIDADE DIGITAL: " + str(integrity) + "%", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#8feef2"))
	draw_rect(Rect2(40, 405, 880, 110), Color("#090a18"))
	draw_string(ThemeDB.fallback_font, Vector2(65, 435), message, HORIZONTAL_ALIGNMENT_LEFT, 820, 16, Color.WHITE)
	draw_string(ThemeDB.fallback_font, Vector2(65, 465), hint, HORIZONTAL_ALIGNMENT_LEFT, 820, 14, Color("#8feef2"))
	var command_text := "     ".join(COMMANDS) + "   |   CONTROLE: A analisar  X ação  B defender  Y sincronizar"
	draw_string(ThemeDB.fallback_font, Vector2(65, 495), command_text, HORIZONTAL_ALIGNMENT_LEFT, 830, 13, Color("#b99cff"))
	if phase == Phase.VICTORY:
		draw_rect(Rect2(0, 0, 960, 540), Color("#03040b", 0.55))
		draw_string(ThemeDB.fallback_font, Vector2(250, 250), "CONTENÇÃO ESTABILIZADA", HORIZONTAL_ALIGNMENT_LEFT, -1, 28, Color("#8feef2"))
		draw_string(ThemeDB.fallback_font, Vector2(275, 285), "A/ENTER: retornar  |  ESC: sair", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color.WHITE)
