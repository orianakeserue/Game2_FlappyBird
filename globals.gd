extends Node


var high_score: int = 0


func update_highscore(score: int) -> void:
	if score > high_score:
		high_score = score
