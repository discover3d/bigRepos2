extends CharacterBody2D


const SPEED = 600.0

@onready var sprite: AnimatedSprite2D = $Sprite

func _process(delta: float) -> void:
	movement_handler(delta)
	animation_handler()

func movement_handler(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func animation_handler():
	sprite.flip_h = velocity.x < 0

	if not is_on_floor():
		if abs(velocity.x) > 0:
			sprite.play("jump")
			return
		else:
			sprite.play("idle")

	if abs(velocity.x) > 0:
		sprite.play("run")
	else:
		sprite.play("idle")
