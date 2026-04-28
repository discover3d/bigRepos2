extends CharacterBody2D

@onready var sprite = $Sprite
@onready var detection_range = $DetectionRange
@onready var equip_prompt = $EquipPrompt
@onready var animations = $Animations

var possessable = false
var target = null
var possesslerp = false

# Process
func _process(delta):
	handles_possess()
	handles_animations()

# Possession
func handles_possess():
	if Input.is_action_just_pressed("possess") and target and possessable:
		print("possessed")
		possesslerp = true
		possessable = false
		equip_prompt.visible = false
		target.can_move = false
		target.total_possessed += 1
		animations.play("fade")
		await animations.animation_finished
		target.can_move = true
		queue_free()

# Animations
func handles_animations():
	if possesslerp:
		target.global_position = target.global_position.lerp(global_position, 0.2)
	if target:
		sprite.animation = target.sprite.animation
		sprite.frame = target.sprite.frame

# Detection Range
func _on_detection_range_body_entered(body):
	if body.is_in_group("Player"):
		target = body

func _on_detection_range_body_exited(body):
	if body.is_in_group("Player"):
		target = null

# Possess Range
func _on_possess_range_body_entered(body):
	if body.is_in_group("Player"):
		equip_prompt.visible = true
		possessable = true

func _on_possess_range_body_exited(body):
	if body.is_in_group("Player"):
		equip_prompt.visible = false
		possessable = false


func _on_soul_jump_range_body_entered(body):
	pass
