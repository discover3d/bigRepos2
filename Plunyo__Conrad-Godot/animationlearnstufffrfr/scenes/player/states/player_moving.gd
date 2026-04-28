extends State
class_name PlayerMove


@export var player : CharacterBody2D
@export var walk_speed : float = 300.0
@export var sprint_speed : float = 600.0

@onready var dash_cooldown_timer: Timer = %DashCooldownTimer

var can_dash
var speed

func enter():
	dash_cooldown_timer.start()

func physics_update(delta: float) -> void:
	movement_handler(delta)

func movement_handler(delta):
	speed = walk_speed if !Input.is_action_pressed("sprint") else sprint_speed

	player.direction = Vector2(
		Input.get_action_strength("right") - Input.get_action_strength("left"),
		Input.get_action_strength("down") - Input.get_action_strength("up")
	).normalized()

	if player.direction != Vector2.ZERO:
		player.rotation = lerp_angle(player.rotation, player.direction.angle() + PI / 2, 0.1)

	player.velocity = player.direction * speed

	if Input.is_action_just_pressed("dash") and player.velocity.length() > 0 and can_dash:
		can_dash = false
		transitioned.emit(self, "playerdashing")

func _on_dash_cooldown_timer_timeout() -> void:
	can_dash = true
