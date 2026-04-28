# PlayerDashing.gd
extends State
class_name PlayerDashing


@export var player: CharacterBody2D
@export var dash_effect: PackedScene
@export var dash_speed: float = 1500.0
@export var dash_duration: float = 0.3

@onready var dash_timer: Timer = $DashTimer
@onready var dash_effect_timer: Timer = $DashEffectTimer
@onready var dash_bar: TextureProgressBar = %DashBar

func enter():
	var bar_tween = create_tween()

	bar_tween.tween_property(dash_bar, "value", 0, dash_duration)
	dash_timer.wait_time = dash_duration
	dash_timer.timeout.connect(_on_dash_timer_timeout)

	dash_timer.start(); dash_effect_timer.start()

func update(delta):
	if dash_timer.time_left <= 0:
		transitioned.emit(self, "playermove")

func physics_update(delta):
	if player and player.direction != Vector2.ZERO:
		player.velocity = player.direction.normalized() * dash_speed

func add_ghost():
	var ghost = dash_effect.instantiate()
	ghost.set_property(player.global_position, player.rotation)
	get_tree().current_scene.add_child(ghost)

func _on_dash_timer_timeout():
	dash_effect_timer.stop()
	transitioned.emit(self, "playermove")

func _on_dash_effect_timer_timeout() -> void:
	add_ghost()
