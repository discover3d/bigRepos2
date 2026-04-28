extends CharacterBody2D

# Movement speed of the character
var speed: float = 200.0

func _process(delta: float) -> void:
	var direction = Vector2.ZERO

	# Check for input in each direction
	if Input.is_action_pressed("ui_right"):
		direction.x += 1
	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_down"):
		direction.y += 1
	if Input.is_action_pressed("ui_up"):
		direction.y -= 1

	# Normalize direction vector to prevent faster diagonal movement
	if direction != Vector2.ZERO:
		direction = direction.normalized()

	# Apply movement
	velocity = direction * speed
	move_and_slide()
