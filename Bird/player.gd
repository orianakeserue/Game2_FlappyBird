extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -200.0

var health: int = 3

signal player_touched_floor

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		emit_signal("player_touched_floor")
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY

	move_and_slide()
