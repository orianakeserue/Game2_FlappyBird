extends CanvasLayer


var score: int = 0
signal retry
signal score_tier_unlocked

func _ready() -> void:
	$UI/GameOver.hide()
	

func _process(delta: float) -> void:
	if score == 30:
		score_tier_unlocked.emit()

func _on_world_game_over() -> void:
	Globals.update_highscore(score)
	$UI/GameOver.show()
	$UI/GameOver/VBoxContainer/ScoreLabel.text = "Score : %s" % score
	$UI/GameOver/VBoxContainer/HighScoreLabel.text = "Highest score: %s" % Globals.high_score


func _on_pipes_player_exited_pipe() -> void:
	if $UI/GameOver.visible == false:
		score += 1
		$UI/ScoreLabel.text = "Score : %s" % score


func _on_reset_button_pressed() -> void:
	score = 0
	$UI/GameOver.hide()
	retry.emit()
