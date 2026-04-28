extends Node3D


@onready var animations = $Animations
@onready var hit_range = $HitRange
@onready var interaction_range = $"../../InteractionRange"

func _process(delta):
	if Input.is_action_just_pressed("lclick") and !animations.is_playing():
		animations.play("Hit")

func _on_hit_range_body_entered(body):
	if body is RigidBody3D and animations.is_playing():
		body.health -= 1
		print(body.health)
	elif body.collision_layer == 1 and animations.is_playing():
		animations.play_backwards("Hit")
