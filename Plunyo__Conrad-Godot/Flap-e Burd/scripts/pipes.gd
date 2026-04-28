extends Node2D

@onready var bottom_pipe = $BottomPipe

const PIPES = preload("res://scenes/pipes.tscn")
const PIPES_SCRIPT = preload("res://scripts/pipes.gd")

var instance

func _on_point_range_body_entered(body):
	pass

func _on_spawn_range_body_entered(body):
	call_deferred("_deferred_spawn_pipe")

func _deferred_spawn_pipe():
	instance = PIPES.instantiate()
	instance.set_script(PIPES_SCRIPT)
	instance.global_position = global_position + Vector2(400, randi_range(-80, 80))
	get_parent().add_child(instance)
