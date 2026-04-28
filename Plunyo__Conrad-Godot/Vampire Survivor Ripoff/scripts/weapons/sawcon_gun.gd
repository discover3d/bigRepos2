extends Node2D

var sawing = false
var instance

var sawcon = preload("res://scenes/weapons/sawcon.tscn")

func _process(delta):
	shoot_saw()

	var target_pos = get_global_mouse_position()
	var target_angle = (target_pos - global_position).angle()

	# Interpolate the rotation towards the target angle
	rotation = lerp_angle(rotation, target_angle, 0.1)  # Adjust the interpolation speed (0.1) as needed

func shoot_saw():
	if Input.is_action_just_pressed("hit") and !Utils.sawcon_active:
		instance = sawcon.instantiate()
		instance.global_position = global_position
		Utils.sawcon_active = true
		get_parent().get_parent().add_child(instance)

func _on_player_sawcon_unequipped():
	instance.animations.play("saw_close")
