extends CharacterBody2D

@export var speed: float = 250
@export var path_follow: PathFollow2D
@export var health: float = 100.0

@onready var health_bar_anchor: Node2D = $HealthBarAnchor
@onready var health_bar: TextureProgressBar = $HealthBarAnchor/HealthBar

var prev_health = health

func _process(delta: float) -> void:
	path_follow.progress += speed * delta
	if path_follow.progress_ratio == 1:
		queue_free()

	handle_health()

func handle_health():
	if prev_health > health:
		health = clamp(health, 0, 100)
		tween_health()
		prev_health = health

	if health == 0:
		path_follow.queue_free()

	health_bar_anchor.rotation = -path_follow.rotation

func tween_health():
	var health_tween = create_tween()
	health_tween.set_trans(Tween.TRANS_BOUNCE)
	health_tween.tween_property(health_bar, "value", health, 0.4).set_ease(Tween.EASE_IN_OUT)
