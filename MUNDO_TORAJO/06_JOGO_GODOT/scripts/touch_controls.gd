extends CanvasLayer
class_name TouchControls

signal interact_pressed
signal submit_pressed
signal digit_pressed(value: String)
signal backspace_pressed
signal journal_pressed
signal close_pressed

var target: CharacterBody2D
var terminal_buttons: Array[Button] = []
var interact_button: Button
var terminal_panel: Control

func _ready() -> void:
	if not DisplayServer.is_touchscreen_available():
		return
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(root)
	_build_movement(root)
	_build_actions(root)
	_build_terminal_pad(root)

func configure(player: CharacterBody2D) -> void:
	target = player

func _build_movement(root: Control) -> void:
	_add_move_button(root, "↑", Vector2(92, 335), Vector2.UP)
	_add_move_button(root, "↓", Vector2(92, 395), Vector2.DOWN)
	_add_move_button(root, "←", Vector2(42, 365), Vector2.LEFT)
	_add_move_button(root, "→", Vector2(142, 365), Vector2.RIGHT)

func _add_move_button(root: Control, label: String, position: Vector2, direction: Vector2) -> void:
	var button := _make_button(root, label, position, Vector2(54, 54))
	button.button_down.connect(func(): 
		if is_instance_valid(target):
			target.call("set_touch_direction", direction, true)
	)
	button.button_up.connect(func():
		if is_instance_valid(target):
			target.call("set_touch_direction", direction, false)
	)

func _build_actions(root: Control) -> void:
	interact_button = _make_button(root, "E", Vector2(850, 375), Vector2(76, 76))
	interact_button.button_down.connect(func(): interact_pressed.emit())
	var journal := _make_button(root, "ARQ", Vector2(850, 315), Vector2(64, 48))
	journal.button_down.connect(func(): journal_pressed.emit())
	var close := _make_button(root, "VOLTAR", Vector2(760, 315), Vector2(78, 48))
	close.button_down.connect(func(): close_pressed.emit())

func _build_terminal_pad(root: Control) -> void:
	terminal_panel = Control.new()
	terminal_panel.position = Vector2(745, 235)
	terminal_panel.size = Vector2(190, 190)
	root.add_child(terminal_panel)
	var positions := [Vector2(0, 0), Vector2(65, 0), Vector2(130, 0)]
	var digits := ["2", "0", "8"]
	for i in range(digits.size()):
		var button := _make_button(terminal_panel, digits[i], positions[i], Vector2(56, 52))
		button.button_down.connect(func(): digit_pressed.emit(digits[i]))
		terminal_buttons.append(button)
	var back := _make_button(terminal_panel, "⌫", Vector2(20, 65), Vector2(64, 52))
	back.button_down.connect(func(): backspace_pressed.emit())
	var confirm := _make_button(terminal_panel, "OK", Vector2(95, 65), Vector2(64, 52))
	confirm.button_down.connect(func(): submit_pressed.emit())
	terminal_panel.visible = false

func set_terminal_mode(active: bool) -> void:
	if not DisplayServer.is_touchscreen_available():
		return
	if is_instance_valid(terminal_panel):
		terminal_panel.visible = active
	if is_instance_valid(interact_button):
		interact_button.visible = not active

func _make_button(parent: Control, label: String, position: Vector2, button_size: Vector2) -> Button:
	var button := Button.new()
	button.text = label
	button.position = position
	button.size = button_size
	button.focus_mode = Control.FOCUS_NONE
	button.add_theme_font_size_override("font_size", 20 if label.length() == 1 else 13)
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0.055, 0.05, 0.12, 0.78)
	normal.border_color = Color("#8feef2")
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(12)
	var pressed := StyleBoxFlat.new()
	pressed.bg_color = Color(0.25, 0.18, 0.42, 0.94)
	pressed.border_color = Color("#b99cff")
	pressed.set_border_width_all(2)
	pressed.set_corner_radius_all(12)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", normal)
	button.add_theme_stylebox_override("pressed", pressed)
	parent.add_child(button)
	return button
