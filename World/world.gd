extends Node2D

var score: int = 0
signal player_exited_pipe

func _on_pipes_player_exited_pipe() -> void:
	score += 1
	print(score)



func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body == %Player:
		emit_signal("player_exited_pipe")
