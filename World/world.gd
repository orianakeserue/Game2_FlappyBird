extends Node2D


var score: int = 0
var health: int = 3

signal health_1
signal health_2
signal game_over

func _on_pipes_player_exited_pipe() -> void:
	score += 1
	print("score = ", score)


func _on_collision_pipe_or_floor() -> void:
	health -= 1
	print("health = ", health)


func _process(_delta: float) -> void:
	if health == 2:
		emit_signal("health_1")
	elif health == 1:
		emit_signal("health_2")
	elif health <= 0:
		print("Game Over.")
		emit_signal("game_over")
		get_tree().paused = true
	
	


func _on_health_1() -> void:
	pass # Replace with function body.
