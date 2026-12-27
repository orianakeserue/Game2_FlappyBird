extends Node2D


var health: int = 3

signal health_1
signal health_2
signal game_over


func _on_collision_pipe_or_floor() -> void:
	health -= 1
	print("health = ", health)


func _process(_delta: float) -> void:
	check_health()


func check_health() -> void:
	if health == 2:
		health_1.emit()
	elif health == 1:
		health_2.emit()
	elif health <= 0:
		game_over_display()


func game_over_display() -> void:
	print("Game Over.")
	game_over.emit()
	get_tree().paused = true
