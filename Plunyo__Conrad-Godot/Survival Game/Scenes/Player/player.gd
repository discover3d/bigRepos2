extends CharacterBody3D
class_name Player


@onready var head = $Head
@onready var camera = $Head/Camera
@onready var crosshair = $UI/Crosshair
@onready var weapons = $Head/Camera/Weapons

# Movement
const WALK_SPEED = 5.0
const SPRINT_SPEED = 8.0
const JUMP_VELOCITY = 4.8
var speed = WALK_SPEED

# Camera
const SENSITIVITY = 0.002
const BOB_FREQ = 2.4
const BOB_AMP = 0.08
var t_bob = 0.0
const BASE_FOV = 75.0
const FOV_CHANGE = 1.5
var locked = false

# Weapons
var inventory = []
var current_weapon_index = 0

const GRAVITY = 9.8

#Basic Setup
func _ready():
	inventory = weapons.get_children()
	activate_weapon(0)

	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta):
	handle_movement(delta)

func handle_movement(delta):
	apply_gravity(delta)
	move_character(delta)
	handle_head_bob(delta)
	handle_fov(delta)
	handle_jump()
	handle_sprint()
	move_and_slide()
	handle_weapons()

func apply_gravity(delta):
	if not is_on_floor():
		velocity.y -= GRAVITY * delta

func handle_jump():
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

func handle_sprint():
	speed = SPRINT_SPEED if Input.is_action_pressed("sprint") and !Input.is_action_pressed("down") else WALK_SPEED

func move_character(delta):
	var input_dir = Input.get_vector("left", "right", "up", "down")
	var direction = (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if is_on_floor():
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = lerp(velocity.x, direction.x * speed, delta * 3.0)
		velocity.z = lerp(velocity.z, direction.z * speed, delta * 3.0)

func handle_head_bob(delta):
	t_bob += delta * velocity.length() * float(is_on_floor())
	camera.transform.origin = calculate_head_bob(t_bob)

func calculate_head_bob(time) -> Vector3:
	var pos = Vector3.ZERO
	pos.y = sin(time * BOB_FREQ) * BOB_AMP
	pos.x = cos(time * BOB_FREQ / 2) * BOB_AMP
	return pos

func handle_fov(delta):
	var velocity_clamped = clamp(velocity.length(), 0.5, SPRINT_SPEED * 2)
	var target_fov = BASE_FOV + FOV_CHANGE * velocity_clamped
	camera.fov = lerp(camera.fov, target_fov, delta * 8.0)

func _unhandled_input(event):
	if event is InputEventMouseMotion and !locked:
		head.rotate_y(-event.relative.x * SENSITIVITY)
		camera.rotate_x(-event.relative.y * SENSITIVITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-90), deg_to_rad(90))

# Weapon Handling
func handle_weapons():
	if Input.is_action_just_pressed("switch_weapons"):
		switch_weapon()

func switch_weapon():
	inventory[current_weapon_index].hide()
	inventory[current_weapon_index].set_process(false)

	current_weapon_index = (current_weapon_index + 1) % inventory.size()

	activate_weapon(current_weapon_index)
func activate_weapon(index):
	for weapon in inventory:
		weapon.hide()
		weapon.set_process(false)

	SoundManager.play("weapon_switch")
	inventory[index].show()
	inventory[index].set_process(true)


#TODO LIST
#-make axe
#-hotbar
