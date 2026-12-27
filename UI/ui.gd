extends CanvasLayer

var score: int = 0

func _on_world_health_1() -> void:
	$UI/HealthContainer/Health2.visible = false


func _on_world_health_2() -> void:
	$UI/HealthContainer/Health3.visible = false


func _on_world_game_over() -> void:
	$UI/GameOver.visible = true


func _on_pipes_player_exited_pipe() -> void:
	score += 1
	$UI/ScoreLabel.text = "Score : %s" % score
