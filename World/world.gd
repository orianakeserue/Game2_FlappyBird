extends Node2D


signal game_over


func _on_collision_pipe_or_floor() -> void:
	print("Game Over.")
	game_over.emit()
	get_tree().paused = true
