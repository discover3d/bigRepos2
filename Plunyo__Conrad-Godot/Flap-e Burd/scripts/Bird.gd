extends CharacterBody2D


@onready var animations = $Animations
@onready var collider = $Collider


const JUMP_VELOCITY = -400.0

@export var speed : float = 3.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var started = false


func _physics_process(delta):
	if Input.is_action_just_pressed("jump"):
		started = true

	if started:
		if not is_on_floor():
			velocity.y += gravity * delta

		# Handle jump.
		if Input.is_action_just_pressed("jump") and !is_on_floor():
			animations.play("jump")
			velocity.y = JUMP_VELOCITY

		position.x += speed

		move_and_slide()

func _on_death_range_body_entered(body):
	if body.is_in_group("Wall"):
		die()

func die():
	SceneTransitions.change_scene("res://scenes/Flappy_Bird.tscn")
	animations.play("die")
