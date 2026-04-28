extends CharacterBody3D

const SPRINT_SPEED = 9.0
const WALK_SPEED = 5.0
const JUMP_VELOCITY = 7
const PLAYER_FREQ = 2.0
const PLAYER_AMP = 0.08
const BASE_FOV = 75.0
const FOV_CHANGE = 1.5

var speed = 5.0
var t_player = 0.0
var gravity = 11.0
var sens = 0.2

@onready var head = $Head
@onready var camera = $Head/Camera3D

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x * sens))
		head.rotate_x(deg_to_rad(-event.relative.y * sens))
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(45))

func _process(delta):
	if Input.is_action_just_pressed("quit"):
		get_tree().quit()

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	if Input.is_action_pressed("sprint"):
		speed = SPRINT_SPEED
	else:
		speed = WALK_SPEED

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("walk_left", "walk_right", "walk_forwards", "walk_backwards")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if is_on_floor():
		if direction:
			velocity.x = direction.x * speed
			velocity.z = direction.z * speed
		else:
			velocity.x = lerp(velocity.x, direction.x * speed, delta * 7.0)
		velocity.z = lerp(velocity.z, direction.z * speed, delta * 7.0)
	else:
		velocity.x = lerp(velocity.x, direction.x * speed, delta * 3.5)
		velocity.z = lerp(velocity.z, direction.z * speed, delta * 3.5)

	#Head Bob
	t_player += delta * velocity.length() * float(is_on_floor())
	camera.transform.origin = _headbob(t_player)

	var velocity_clamped = clamp(velocity.length(), 0.5, SPRINT_SPEED * 2)
	var target_fov = BASE_FOV + FOV_CHANGE * velocity_clamped
	camera.fov = lerp(camera.fov, target_fov, delta * 8.0)

	move_and_slide()
	
	rotate_y(deg_to_rad(-event.relative.x * sens))
		head.rotate_x(deg_to_rad(-event.relative.y * sens))
		head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(45))

	if Input.is_action_pressed("look_up"):
		rotate_y(deg_to_rad(sens))
	if Input.is_action_pressed("look_down"):
		rotate_y(deg_to_rad(-sens))
	if Input.is_action_pressed("look_"):
		head.rotate_y(deg_to_rad(sens))
	if Input.is_action_pressed("look_"):
		head.e_y(deg_to_rad(sens)

	head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(45))

func _headbob(time) -> Vector3:
	var pos = Vector3.ZERO
	pos.y = sin(time * PLAYER_FREQ) * PLAYER_AMP
	return pos
