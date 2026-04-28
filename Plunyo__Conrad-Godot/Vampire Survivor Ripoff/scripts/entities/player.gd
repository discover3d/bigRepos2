extends CharacterBody2D

signal sawcon_unequipped

# Health Variables
@export var health = 100
var time_before_hit = 5
var time_before_regen = 5
var prev_health = health

# Movement Variables
@export var speed = 200
const WALK_SPEED = 200
const SPRINT_SPEED = WALK_SPEED * 2
var isSprinting = false

# Weapons
var weapons = []
@onready var sawcon_gun = $SawconGun
var current_weapon_index = 0
@onready var boomerang = $Boomerang

# Onready Variables
@onready var collider = $Collider
@onready var sprite = $Sprite
@onready var health_bar = $HealthBar
@onready var camera = $Camera
@onready var animations = $Animations

func _ready():
	# Add weapons to the array
	weapons.append(boomerang)
	weapons.append(sawcon_gun)

	activate_weapon(0)

func _process(delta):
	handle_movement()
	handle_health()
	handle_weapons()

# Weapon Handling
func handle_weapons():
	if Input.is_action_just_pressed("switch_weapon"):
		switch_weapon()

func switch_weapon():
	weapons[current_weapon_index].hide()
	weapons[current_weapon_index].set_process(false)

	current_weapon_index = (current_weapon_index + 1) % weapons.size()

	# Activate the new weapon
	activate_weapon(current_weapon_index)
func activate_weapon(index):
	if weapons[current_weapon_index].name == "SawconGun":
		print("Switching to sawcon_gun")
		SoundMgr.play("sawcon_equip")
	elif weapons[current_weapon_index].name == "boomerang":
		print("Switching to sword")
		SoundMgr.play("sword_equip")
	else:
		print("Weapon name not recognized: ", weapons[current_weapon_index].name)

	for weapon in weapons:
		weapon.hide()
		weapon.set_process(false)

	weapons[index].show()
	weapons[index].set_process(true)

# Movement
func handle_movement():
	if Input.is_action_pressed("sprint"):
		isSprinting = true
		speed = SPRINT_SPEED
		sprite.speed_scale = 2.0
	else:
		isSprinting = false
		speed = WALK_SPEED
		sprite.speed_scale = 1.0

	var direction = Vector2.ZERO

	if Input.is_action_pressed("right"):
		direction.x += 1
	if Input.is_action_pressed("left"):
		direction.x -= 1
	if Input.is_action_pressed("down"):
		direction.y += 1
	if Input.is_action_pressed("up"):
		direction.y -= 1

	direction = direction.normalized()
	velocity = direction * speed
	move_and_slide()
	update_animation(direction)

# Health
func handle_health():
	if prev_health > health:
		SoundMgr.play("player_hurt")
		animations.play("hurt")
		time_before_hit = 5
		prev_health = health

	if health <= 0:
		if !animations.is_playing():
			get_tree().change_scene_to_file("res://scenes/map.tscn")
			Utils.sawcon_active = false

	health = clamp(health, 0, 100)
	health_bar.value = health

# Animations
func update_animation(direction):
	if direction != Vector2.ZERO:
		if direction.x > 0:
			sprite.flip_h = false
		elif direction.x < 0:
			sprite.flip_h = true
		sprite.play("skip")
	else:
		sprite.play("idle")


func _on_regen_timer_timeout():
	time_before_hit -= 1
	time_before_hit = clamp(time_before_hit, 0, 5)

	if time_before_hit == 0:
		health += 5
