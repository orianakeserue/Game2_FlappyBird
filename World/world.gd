extends Node2D

var score: int = 0
var health: int = 3

func _on_pipes_player_exited_pipe() -> void:
	score += 1
	print("score = ", score)


func _on_pipes_player_collision_pipe() -> void:
	health -= 1
	print("health = ", health)
