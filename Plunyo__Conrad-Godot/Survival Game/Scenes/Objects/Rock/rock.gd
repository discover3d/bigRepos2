extends RigidBody3D


@onready var break_particles = $BreakParticles
@onready var shape = $Shape

@export var health = 3

var prev_health = health

func _process(delta):
	if prev_health > health:
		prev_health = health
		break_particles.emitting = true

	if health == 0: shape.visible = false

func _on_break_particles_finished():
	if health == 0:
		queue_free()
