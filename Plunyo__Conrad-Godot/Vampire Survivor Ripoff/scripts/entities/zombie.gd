extends CharacterBody2D

signal died

# Onready Variables
@onready var attack_range = $AttackRange
@onready var detection_range = $DetectionRange
@onready var health_bar = $HealthBar
@onready var sprite = $Sprite
@onready var animations = $Animations

# Exported Variables
@export var speed = 200.0
@export var attack_damage = 10
@export var attack_interval = 0.7  # Time between attacks in seconds
@export var health = 100
@export var knockback_force = 300.0

# Internal Variables
var dead = false
var target = null
var can_attack = false
var attack_timer = 0.0
var is_attacking = false
var prev_health = health
var current_animation = ""
var stun_time = 0.2
var stun_timer = 0.0

func _ready():
	detection_range.body_entered.connect(_on_detection_range_body_entered)
	attack_range.body_entered.connect(_on_attack_range_body_entered)
	attack_range.body_exited.connect(_on_attack_range_body_exited)
	sprite.animation_finished.connect(_on_sprite_animation_finished)

func _process(delta):
	if dead:
		return

	if stun_timer > 0:
		stun_timer -= delta
		sprite.pause()
		return
	else:
		sprite.play()

	if target and !dead:
		_move_towards_target(delta)
		_handle_anims((target.global_position - global_position).normalized())
		
		if can_attack and not is_attacking:
			_handle_attack(delta)
	else:
		_handle_anims(Vector2.ZERO)

	_handle_health()

func _move_towards_target(delta):
	var direction = (target.global_position - global_position).normalized()
	velocity = direction * speed
	move_and_slide()

func _handle_anims(direction):
	var new_animation = ""

	if is_attacking:
		new_animation = "attack"
	elif direction != Vector2.ZERO:
		sprite.flip_h = direction.x < 0
		new_animation = "run"
	elif dead:
		new_animation = "die"
	else:
		new_animation = "idle"
	
	if current_animation != new_animation:
		sprite.play(new_animation)
		current_animation = new_animation

func _handle_health():
	if prev_health > health:
		animations.play("hit")
		SoundMgr.play("zombie_hurt")
		prev_health = health
		stun_timer = stun_time  # Apply stun

	if health == 0:
		dead = true

	health = clamp(health, 0, 100)
	health_bar.value = health

func _die():
	sprite.play("die")
	await sprite.animation_finished
	SoundMgr.play("zombie_death")
	queue_free()

func _handle_attack(delta):
	attack_timer -= delta
	if attack_timer <= 0:
		attack_timer = attack_interval
		is_attacking = true
		sprite.play("attack")
		if target and target.is_in_group("player"):
			target.health -= attack_damage
		await sprite.animation_finished
		
		is_attacking = false
		
		if target and !dead:
			_handle_anims((target.global_position - global_position).normalized())
		else:
			_handle_anims(Vector2.ZERO)

func apply_knockback():
	if target:
		var knockback_direction = (target.global_position - global_position).normalized()
		target.velocity += knockback_direction * knockback_force

func _on_detection_range_body_entered(body):
	if body.is_in_group("player"):
		target = body

func _on_attack_range_body_entered(body):
	if body.is_in_group("player"):
		can_attack = true

func _on_attack_range_body_exited(body):
	if body.is_in_group("player"):
		can_attack = false
		is_attacking = false
		attack_timer = 0.0

func _on_sprite_animation_finished():
	if sprite.animation == "die":
		emit_signal("died")
		target.health += 5
		queue_free()

func _on_health_bar_value_changed(value):
	if value == 0:
		_die()
