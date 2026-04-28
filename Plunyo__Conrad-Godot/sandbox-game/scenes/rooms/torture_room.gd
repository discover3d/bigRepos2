extends Node2D

@onready var selector: Area2D = $Selector

var pull_power = 20
var selected_object: RigidBody2D = null
var hover_object: RigidBody2D = null

func _process(delta):
	selector.global_position = get_global_mouse_position()
	handle_grabbing()

func handle_grabbing():
	if Input.is_action_pressed("click"):
		if selected_object:
			move_selected_object()
		elif hover_object:
			selected_object = hover_object
	elif Input.is_action_just_released("click"):
		release_object()

func move_selected_object():
	var a = selected_object.global_position
	var b = get_global_mouse_position()
	selected_object.set_linear_velocity((b - a) * pull_power)

func release_object():
	if selected_object:
		selected_object.set_linear_velocity(Vector2.ZERO)
		selected_object = null

func _on_selector_body_entered(body):
	if body is RigidBody2D:
		hover_object = body

func _on_selector_body_exited(body):
	if body is RigidBody2D:
		hover_object = null
