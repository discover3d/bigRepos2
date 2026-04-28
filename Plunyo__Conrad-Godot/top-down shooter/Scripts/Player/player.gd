extends CharacterBody2D


#Shooting
const BULLET = preload("res://Scenes/Player/Gun/bullet.tscn")
var instance
var bullet_speed = 1000
@onready var bullet_spawn_point = $BulletSpawnPoint

# Movement Variables
@export var speed: float = 350.0
@export var damping: float = 0.1

var input_mapping = {
	"up": Vector2(0, -1),
	"down": Vector2(0, 1),
	"left": Vector2(-1, 0),
	"right": Vector2(1, 0)
}

func _process(delta: float) -> void:
	movement(delta)
	look_at_mouse()

	#Firing
	if Input.is_action_just_pressed("shoot"):
		fire()

# Movement
func movement(delta: float) -> void:
	var direction: Vector2 = Vector2.ZERO

	for action in input_mapping.keys():
		if Input.is_action_pressed(action):
			direction += input_mapping[action]

	direction = direction.normalized()

	var target_velocity = direction * speed

	velocity = lerp(velocity, target_velocity, damping)

	move_and_slide()

# Look at mouse
func look_at_mouse():
	var target_pos = get_global_mouse_position()
	var target_angle = (target_pos - global_position).angle() + PI / 2

	rotation = lerp_angle(rotation, target_angle, 0.09)

#Shooting
func fire():
	instance = BULLET.instantiate()
	instance.global_position = bullet_spawn_point.global_position
	instance.rotation = rotation
	instance.velocity = Vector2(0, -bullet_speed).rotated(rotation)
	get_tree().current_scene.add_child(instance)
