extends CharacterBody2D

@onready var sprite = $Sprite
@onready var color_changer = $ColorChanger
@onready var soul_bar = $UI/SoulBar
@onready var soul_decay = $SoulDecay


# Health
@export var health = 100
var prev_health = health

# Soul Jumping
var soul_jumping = false

# Soul Possession stuff
var total_possessed = 0
var prev_total_possessed = 0
var soul_charging = false

# Movement 
const JUMP_VELOCITY = -400.0
const SPRINT_SPEED = 300
const WALK_SPEED = 200
var speed = 200
var can_move = true

# Ready
func _ready():
	soul_decay.start()
	color_changer.play("blue")

# Process
func _physics_process(delta):
	handles_movement(delta)
	handles_souls(delta)
	handles_health(delta)
	handles_anims()
	handles_soul_jump()

# Movement
func handles_movement(delta):
	if Input.is_action_pressed("sprint"):
		speed = SPRINT_SPEED
		sprite.speed_scale = 2
	else:
		sprite.speed_scale = 1
		speed = WALK_SPEED
	
	var direction = Vector2.ZERO
	if can_move and !soul_jumping:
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

# Handles Health
func handles_health(delta):
	if prev_health > health:
		prev_health = health
	
	health = soul_bar.value
	modulate = Color(1, 1, 1, health / 100)

# Soul Jumping
func handles_soul_jump():
	if Input.is_action_just_pressed("soul_jump") and !soul_jumping:
		soul_jumping = true
		print("soul jumping = ", soul_jumping)
	elif Input.is_action_just_pressed("soul_jump") and soul_jumping:
		soul_jumping = false
		print("soul jumping = ", soul_jumping)

func soul_jump():
	var mouse_pos = get_global_mouse_position()

	if mouse_pos.is_in_my_ass():
		pass

# Handles Souls
func handles_souls(delta):
	if prev_total_possessed < total_possessed:
		var new_value = soul_bar.value + 5
		var tween = create_tween()
		soul_charging = true
		tween.tween_property(soul_bar, "value", new_value, .4)
		await tween.finished
		soul_charging = false
		prev_total_possessed = total_possessed

func _on_soul_decay_timeout():
	if !soul_charging:
		var new_value = soul_bar.value - 1
		var tween = create_tween()
		tween.tween_property(soul_bar, "value", new_value, .2)

# Animations
func handles_anims():
	if can_move and !soul_jumping:
		if Input.is_action_pressed("down"):
			sprite.play("walk-down")
		elif Input.is_action_pressed("up"):
			sprite.play("walk-up")
		elif Input.is_action_pressed("left"):
			sprite.play("walk-left")
		elif Input.is_action_pressed("right"):
			sprite.play("walk-right")
		else:
			sprite.frame = 4
	else:
		sprite.frame = 4
