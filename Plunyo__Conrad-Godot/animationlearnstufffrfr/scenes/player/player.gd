extends CharacterBody2D

const SPEED = 600.0

@onready var animated_sprite = $AnimatedSprite
@onready var trail_particles = $TrailParticles
@onready var dash_cooldown_timer: Timer = $StateMachine/PlayerDashing/DashCooldownTimer
@onready var dash_bar: TextureProgressBar = $DashBar

var direction = Vector2.ZERO

func _process(delta):
	animation_handler()

func _physics_process(delta: float) -> void:
	move_and_slide()

func animation_handler():
	trail_particles.emitting = velocity.length() > 0

	dash_bar.value = 100 - (dash_cooldown_timer.time_left / dash_cooldown_timer.wait_time) * 100
