extends Node2D


signal game_over


func _on_collision_pipe_or_floor() -> void:
	game_over.emit()


func _on_canvas_layer_retry() -> void:
	get_tree().reload_current_scene()
