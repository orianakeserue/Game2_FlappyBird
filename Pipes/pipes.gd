extends Node2D

signal pipe_exited_screen
signal player_exited_pipe
signal player_collision_pipe

var speed: float = 300.0

func _physics_process(delta: float) -> void:
	self.global_position.x = global_position.x - speed * delta
	
	if self.global_position.x <= 0.0:
		emit_signal("pipe_exited_screen")


func _on_score_area_body_entered(body: Node2D) -> void:
	if body == %Player:
		emit_signal("player_exited_pipe")


func _on_pipe_exited_screen() -> void:
	self.global_position.x = 1200
	self.global_position.y = randf_range(290.0, 600.0)


func _on_down_pipe_damage_area_body_entered(body: Node2D) -> void:
	if body == %Player:
		emit_signal("player_collision_pipe")


func _on_up_pipe_damage_area_body_entered(body: Node2D) -> void:
	if body == %Player:
		emit_signal("player_collision_pipe")
