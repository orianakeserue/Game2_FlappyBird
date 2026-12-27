extends Node2D

signal player_exited_pipe
signal player_collision_pipe

var speed: float = 300.0
var speed_boost: int = 0

@onready var viewport_size: Vector2 = get_viewport().get_visible_rect().size


# Makes the pipes constantly move towards the left of the screen
func _physics_process(delta: float) -> void:
	self.global_position.x = global_position.x - speed * delta
	

# Emits a signal when player passes the pipes
func _on_score_area_body_entered(body: Node2D) -> void:
	if body == %Player:
		player_exited_pipe.emit()

# When pipes exit visible screen, it goes back to the end of the queue of pipes and randmoizes its y-coordinates
func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	self.global_position.x = viewport_size.x - (self.global_position.x * 2.5)
	self.global_position.y = viewport_size.y - randf_range(180.0, 420.0)

# Emits a signal when player collision with pipes
func _on_pipe_damage_area_body_entered(body: Node2D) -> void:
	if body == %Player:
		player_collision_pipe.emit()


func _on_score_tier_unlocked() -> void:
	speed = 450.0
