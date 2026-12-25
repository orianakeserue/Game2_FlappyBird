extends Node2D


signal pipe_exited_screen

const SPEED: float = 300.0

func _physics_process(delta: float) -> void:
	self.global_position.x = global_position.x - SPEED * delta
	
	if global_position.x <= 0.0:
		emit_signal("pipe_exited_screen")



func _on_exited_screen() -> void:
	self.global_position.x = 1200
	self.global_position.y = randf_range(290.0, 600.0)
