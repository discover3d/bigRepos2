extends State
class_name EnemyFollow

@export var speed: float = 500.0
@export var enemy: CharacterBody2D
@export_range (0, 100) var stop_range: float = 50

@onready var follow_timer: Timer = $FollowTimer

var look_direction = Vector2.ZERO
var direction = Vector2.ZERO
var player: CharacterBody2D

func enter():
	follow_timer.start()

func physics_update(delta):
	if player and direction.length() > stop_range:
		enemy.velocity = direction.normalized() * speed
	else:
		enemy.velocity = Vector2()

	look_direction = player.global_position - enemy.global_position
	enemy.rotation = lerp_angle(enemy.rotation, direction.angle() + PI / 2, 0.2)

func exit():
	follow_timer.stop()

func _on_detection_range_body_entered(body) -> void:
	if body.is_in_group("Player"):
		player = body

func _on_detection_range_body_exited(body: Node2D) -> void:
	transitioned.emit(self, "enemyidle")

func _on_follow_timer_timeout() -> void:
	if player: direction = player.global_position - enemy.global_position
