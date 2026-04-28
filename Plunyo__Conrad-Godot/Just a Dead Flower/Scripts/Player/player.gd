extends CharacterBody2D

@onready var sprite = $Sprite
@onready var animation = $Animation

# Wilted Variables
var is_wilted = false
var can_wilt = true

# Movement Variables
@export var speed: float = 350.0
@export var damping: float = 0.9
var can_move = true

var input_mapping = {
	"up": Vector2(0, -1),
	"down": Vector2(0, 1),
	"left": Vector2(-1, 0),
	"right": Vector2(1, 0)
}

func _process(delta: float) -> void:
	movement(delta)
	wilting()
	animations()

# Movement
func movement(delta: float) -> void:
	if !can_move: return

	var direction: Vector2 = Vector2.ZERO

	for action in input_mapping.keys():
		if Input.is_action_pressed(action):
			direction += input_mapping[action]

	direction = direction.normalized()

	var target_velocity = direction * speed

	velocity = lerp(velocity, target_velocity, damping)

	move_and_slide()

# Wilt
func wilting():
	if Input.is_action_just_pressed("wilt"):
		wilt()
	
	if Input.is_action_just_released("wilt"):
		unwilt()

func wilt():
	tween_rotation_to_zero(0.2, false)
	animation.play("Hide")
	can_move = false
	await animation.animation_finished
	is_wilted = true

func unwilt():
	animation.play_backwards("Hide")
	await animation.animation_finished
	is_wilted = false
	can_move = true

# Animations
func animations() -> void:
	if velocity.x != 0:
		sprite.flip_h = velocity.x > 0

	if animation.current_animation == "Hide" or is_wilted: return

	if velocity.length() > 0:
		if not animation.is_playing() or animation.current_animation != "Walk":
			tween_rotation_to_zero(0.05, true)
			animation.play("Walk")
	else:
		tween_rotation_to_zero(0.2, false)

func tween_rotation_to_zero(speed, wait) -> void:
	var rot_tween = create_tween()
	rot_tween.tween_property(self, "rotation", 0, speed)
	
	if wait:
		await rot_tween.finished
