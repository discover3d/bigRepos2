extends Node2D

@onready var sprite = $Boomerang
@onready var animations = $Animations

func _ready():
	animations.get_animation("attack").track_set_key_value(1, 1, 2160)

func _process(delta):
	var targetPos = get_global_mouse_position()
	var targetAngle = (targetPos - global_position).angle() + PI / 2

	# Interpolate the rotation towards the target angle
	rotation = lerp_angle(rotation, targetAngle, 0.1)  # Adjust the interpolation speed (0.1) as needed

	boom_to_mouse()

	#if Input.is_action_just_pressed("hit"):
		#if !animations.is_playing():
			#animations.play("attack")

func boom_to_mouse():
	animations.get_animation("attack").track_set_key_value(0, 1, get_local_mouse_position() + Vector2(0, -80))
	animations.get_animation("attack").track_set_key_value(2, 1, get_local_mouse_position() + Vector2(0, -80))


func _on_hit_range_body_entered(body):
	if body.is_in_group("zombie"):
		body.health -= 20
		if body.health == 0:
			get_parent().health += 10
