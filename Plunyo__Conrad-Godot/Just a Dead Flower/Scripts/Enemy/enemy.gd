extends CharacterBody2D

@onready var hmm_and_ahh = $HmmAndAHH
@onready var outer_detection_range = $OuterDetectionRange
@onready var inner_detection_range = $InnerDetectionRange
@onready var wander_timer = $WanderTimer  # Assuming you have a Timer node for wandering

var player = null
var chase_player = false
var wander_direction = Vector2.ZERO
var speed = 300.0
const WANDER_TIME = 2.0  # Time in seconds to change direction

func _ready():
	wander_timer.wait_time = WANDER_TIME
	wander_timer.start()
	
func _physics_process(delta):
	if chase_player and player:
		if global_position.distance_to(player.global_position) > 20:
			var dir = (player.global_position - global_position).normalized()
			velocity = dir * speed
		else:
			velocity = Vector2.ZERO
	else:
		velocity = wander_direction * speed
	
	move_and_slide()

func _on_check_rate_timeout():
	if player and is_player_in_inner_detection_range() and !player.is_wilted:
		hmm_and_ahh.visible = true
		hmm_and_ahh.frame = 0
		chase_player = true
		speed = 300
	elif player and is_player_in_outer_detection_range() and !player.is_wilted:
		hmm_and_ahh.visible = true
		hmm_and_ahh.frame = 1
		chase_player = true
		speed = 50
	else:
		hmm_and_ahh.visible = false
		chase_player = false

func is_player_in_outer_detection_range() -> bool:
	return outer_detection_range.overlaps_body(player)

func is_player_in_inner_detection_range() -> bool:
	return inner_detection_range.overlaps_body(player)

func _on_outer_detection_range_body_entered(body):
	if body.is_in_group("Player"):
		player = body

func _on_outer_detection_range_body_exited(body):
	if body.is_in_group("Player"):
		player = null
		chase_player = false

func _on_wander_timer_timeout():
	wander_direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
