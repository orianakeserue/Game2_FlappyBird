extends CanvasLayer

var score: int = 0


func _on_world_game_over() -> void:
	$UI/GameOver.visible = true
	$UI/GameOver/VBoxContainer/ScoreLabel.text = "Score : %s" % score

func _on_pipes_player_exited_pipe() -> void:
	score += 1
	$UI/ScoreLabel.text = "Score : %s" % score


func _on_reset_button_pressed() -> void:
	pass # Replace with function body.
