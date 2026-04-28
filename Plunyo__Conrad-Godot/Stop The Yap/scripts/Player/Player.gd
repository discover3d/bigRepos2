extends CharacterBody2D
class_name Player

# Onready Vars
@onready var sprite = $Sprite
@onready var animations = $Animations

# Movement
@export var speed := 500.0
@export var acceleration := 6550.0
@export var friction := 5000.0

var input_map = {
		"right": Vector2.RIGHT,
		"left": Vector2.LEFT,
		"down": Vector2.DOWN,
		"up": Vector2.UP
	}

func _process(delta):
	_handle_movement(delta)
	_handle_animations()

# Movement
func _handle_movement(delta):
	var direction = Vector2.ZERO


	for action in input_map.keys():
		if Input.is_action_pressed(action):
			direction += input_map[action]

	direction = direction.normalized()

	_apply_velocity(delta, direction)
	move_and_slide()

func _apply_velocity(delta, direction):
	if direction != Vector2.ZERO:
		velocity = velocity.move_toward(direction * speed, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)

# Animations
func _handle_animations():
	if abs(velocity.x + velocity.y) > 0:
		sprite.play("run")
		sprite.flip_h = velocity.x < 0
	else:
		sprite.play("idle")

