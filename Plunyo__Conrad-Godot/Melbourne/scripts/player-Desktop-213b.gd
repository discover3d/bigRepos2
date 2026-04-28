extends CharacterBody2D


const JUMP_VELOCITY = -1000.0

const MAX_ZOOM = 1.4
const MIN_ZOOM = 0.4
const SPRINT_SPEED = 900.0
const WALK_SPEED = 500.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = 1800.0
var isMoving = false
var isSprinting = false
var curr_anim = "" # Initialize curr_anim with an empty string
var speed = 500.0
var zoom = 0.5

@onready var walk_anims = $AnimatedSprite2D
@onready var camera = $Camera2D


func _physics_process(delta):
	
	if Input.is_action_pressed("walk_left"):
		if not is_on_floor():
			if walk_anims.frame == 0:
				walk_anims.frame = 1
			elif walk_anims.frame == 2:
				walk_anims.frame = 3
			else:
				walk_anims.frame = 3
		else:
			walk_anims.play("walk_left", isSprinting)
		isMoving = true
		curr_anim = "walk_left"
	elif Input.is_action_pressed("walk_right"):
		if not is_on_floor():
			if walk_anims.frame == 0:
				walk_anims.frame = 1
			elif walk_anims.frame == 2:
				walk_anims.frame = 3
			else:
				walk_anims.frame = 3
		else:
			walk_anims.play("walk_right", isSprinting)
		isMoving = true
		curr_anim = "walk_right"
	else:
		if not is_on_floor():
			walk_anims.frame = 1
		else:
			walk_anims.frame = 0
	
	if Input.is_action_pressed("sprint"):
		isSprinting = 2.5
		speed = SPRINT_SPEED
	else:
		isSprinting = 1.0
		speed = WALK_SPEED
	
	if Input.is_action_just_pressed("reset_position"):
		set_position(Vector2(100, 500))
		print(Vector2(100, 500))
	
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta * 2
		

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_action_strength("walk_right") - Input.get_action_strength("walk_left")
	velocity.x = direction * speed
	
	move_and_slide()
