extends Node2D

@onready var selector = $Selector
@onready var spawn_timer = $SpawnTimer
@onready var object_container = $ObjectContainer

const ROCK = preload("res://scenes/objects/rock/rock.tscn")
const STICK = preload("res://scenes/objects/stick/stick.tscn")
const SCISSORS = preload("res://scenes/objects/scissors/scissors.tscn")

var objects = [ROCK, STICK, SCISSORS]

var pull_power = 20
var selected_object: RigidBody2D = null

func _process(delta):
	selector.global_position = get_global_mouse_position()
	handle_grabbing()

func handle_grabbing():
	if Input.is_action_pressed("grab"):
		if selected_object:
			move_selected_object()
	elif Input.is_action_just_released("grab"):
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
	if selected_object: return
	if body is RigidBody2D:
		selected_object = body

func _on_spawn_timer_timeout():
	var temp_obj = objects.pick_random().instantiate()
	temp_obj.global_position = Vector2(randf_range(0, 1152), 0)
	object_container.add_child(temp_obj)
