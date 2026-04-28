extends State
class_name EnemyIdle


@export var enemy: CharacterBody2D
@export var speed : float = 200.0

var direction = Vector2.ZERO
var wander_time : float

func randomize_wander():
	direction = Vector2(randf_range(-1, 1), randf_range(-1, 1))
	wander_time = randf_range(1, 3)

func enter():
	randomize_wander()

func update(delta):
	if wander_time > 0:
		wander_time -= delta
		enemy.rotation = lerp_angle(enemy.rotation, direction.angle() + PI / 2, 0.1)
	else:
		randomize_wander()

	if enemy: enemy.velocity = direction * speed

func _on_detection_range_body_entered(body: Node2D) -> void:
	transitioned.emit(self, "enemyfollow")
