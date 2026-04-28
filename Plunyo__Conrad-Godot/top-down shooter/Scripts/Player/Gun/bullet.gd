extends CharacterBody2D

@export var lifetime: float = 2.0

@onready var ray = $Ray

func _process(delta: float) -> void:
	position += velocity * delta

	if ray.is_colliding():
		var collider = ray.get_collider()
		if collider.is_in_group("Enemy"):
			collider.queue_free()
			queue_free()
		else:
			queue_free()

	if lifetime <= 0:
		queue_free()

func _on_timer_timeout():
	lifetime -= 1
