extends Node2D


@onready var sprite: Sprite2D = $Sprite

func _ready() -> void:
	ghosting()

func set_property(tx_pos, tx_rotation):
	position = tx_pos
	rotation = tx_rotation

func ghosting():
	var tween_fade = create_tween()

	tween_fade.tween_property(sprite, "self_modulate", Color(1, 1, 1, 0), 0.5)
	await tween_fade.finished

	queue_free()
