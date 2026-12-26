extends CanvasLayer


func _on_world_health_1() -> void:
	$UI/HealthContainer/Health2.visible = false


func _on_world_health_2() -> void:
	$UI/HealthContainer/Health3.visible = false


func _on_world_game_over() -> void:
	$UI/GameOver.visible = true
