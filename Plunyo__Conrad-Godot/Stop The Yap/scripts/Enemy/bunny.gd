extends CharacterBody2D


@onready var sprite = $Sprite

@export var look_left = true

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var gravity = -980


func _physics_process(delta):
	_handle_animations()

# Animations
func _handle_animations():
	if look_left:
		scale.x = -1
	else:
		scale.x = 1

	if abs(velocity.x + velocity.y) > 0:
		sprite.play("run")
		sprite.flip_h = velocity.x < 0
	else:
		sprite.play("idle")

