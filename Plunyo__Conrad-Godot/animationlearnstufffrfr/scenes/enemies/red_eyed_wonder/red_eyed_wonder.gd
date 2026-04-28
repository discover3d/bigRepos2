extends CharacterBody2D


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite
@onready var trail_particles: CPUParticles2D = $TrailParticles

func _ready() -> void:
	animated_sprite.play("default")

func _physics_process(delta):
	move_and_slide()

	trail_particles.emitting = true if velocity.length() > 0 else false
