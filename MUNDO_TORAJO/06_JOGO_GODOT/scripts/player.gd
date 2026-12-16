extends CharacterBody2D

@export var speed: float = 190.0
@export var bob_amount: float = 1.5
@export var bob_speed: float = 9.0

@onready var visual: Polygon2D = $Visual
@onready var eye: Polygon2D = $Eye

var facing := Vector2.DOWN
var animation_clock := 0.0
var touch_directions: Dictionary = {}

func _physics_process(delta: float) -> void:
	var direction := Vector2.ZERO

	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		direction.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		direction.x += 1.0
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		direction.y -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		direction.y += 1.0
	for touch_direction in touch_directions.keys():
		if touch_directions[touch_direction]:
			direction += touch_direction

	if direction.length_squared() > 0.0:
		facing = direction.normalized()
		animation_clock += delta * bob_speed
	else:
		animation_clock = 0.0

	velocity = direction.normalized() * speed
	move_and_slide()
	_update_visual()

func set_touch_direction(direction: Vector2, pressed: bool) -> void:
	touch_directions[direction] = pressed

func clear_touch_directions() -> void:
	touch_directions.clear()

func _process(_delta: float) -> void:
	if velocity.length_squared() <= 1.0:
		_update_visual()

func _update_visual() -> void:
	if not is_instance_valid(visual) or not is_instance_valid(eye):
		return

	var moving := velocity.length_squared() > 1.0
	visual.position.y = -absf(sin(animation_clock)) * bob_amount if moving else 0.0
	visual.rotation = facing.angle() * 0.08
	eye.position = Vector2(4.0, -3.0) + facing * 2.0
