extends Node


@onready var path_line: Path2D = $Path/PathLine
@onready var spawn_timer: Timer = $SpawnTimer

const ENEMY = preload("res://enemies/enemy/enemy.tscn")

func _on_spawn_timer_timeout() -> void:
	var enemy = ENEMY.instantiate()
	path_line.add_child(enemy)
	if spawn_timer.wait_time > 0.01:
		spawn_timer.wait_time -= 0.01
