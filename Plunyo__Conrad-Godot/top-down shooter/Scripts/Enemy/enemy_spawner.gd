extends Node2D


const ENEMY = preload("res://Scenes/Enemy/enemy.tscn")
var can_spawn = false

func _on_timer_timeout():
	if can_spawn and General.total_enemys < 200:
		General.total_enemys += 1
		var instance = ENEMY.instantiate()
		add_child(instance)


func _on_spawn_range_body_entered(body):
	can_spawn = true


func _on_spawn_range_body_exited(body):
	can_spawn = false
