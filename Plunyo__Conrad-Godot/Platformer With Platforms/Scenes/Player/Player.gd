extends CharacterBody2D

@onready var sprite = $Sprite

# Movement
const SPEED = 300.0
const JUMP_VELOCITY = -600.0

# Physics
const GRAVITY = 1200.0
const WALL_GRAVITY = 100.0
const WALL_JUMP_VELOCITY = Vector2(400, -400)

var wall_sliding = false
var wall_jumping = false

# Process
func _process(delta):
	handle_movement(delta)
	handle_animations()

# Movement
func handle_movement(delta):
	if is_on_wall() and !is_on_floor() and velocity.y > 0:
		start_wall_slide()
	else:
		stop_wall_slide()
		apply_gravity(delta)

	# Handle jump
	if Input.is_action_just_pressed("ui_accept"):
		if is_on_floor():
			jump()
		elif wall_sliding:
			wall_jump()

	# Handle horizontal movement
	handle_horizontal_movement()

	# Apply movement
	move_and_slide()

# Start wall sliding
func start_wall_slide():
	wall_sliding = true
	velocity.y = WALL_GRAVITY

# Stop wall sliding
func stop_wall_slide():
	wall_sliding = false

# Apply gravity
func apply_gravity(delta):
	if not is_on_floor():
		velocity.y += GRAVITY * delta

# Handle horizontal movement
func handle_horizontal_movement():
	var direction = Input.get_axis("walk_left", "walk_right")
	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * 2) # Smooth deceleration

# Jump function
func jump():
	velocity.y = JUMP_VELOCITY

# Wall jump function
func wall_jump():
	wall_sliding = false
	wall_jumping = true
	var wall_dir = get_wall_direction()
	velocity.x = wall_dir * WALL_JUMP_VELOCITY.x
	velocity.y = WALL_JUMP_VELOCITY.y

# Get wall direction (-1 for left, 1 for right)
func get_wall_direction():
	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		if collision and abs(collision.get_normal().x) > 0.9: # Ensuring it's a side wall
			return -sign(collision.get_normal().x) # Invert the normal direction for correct wall jump
	return 0

# Animations
func handle_animations():
	if not is_on_floor():
		if velocity.y < 0:
			sprite.play("jump")
		elif wall_sliding:
			sprite.play("wall_jump")
		else:
			sprite.play("fall")
	elif abs(velocity.x) > 0:
		sprite.play("run")
	else:
		sprite.play("idle")

	sprite.flip_h = velocity.x < 0
