extends Node3D


@onready var interaction_range = $"../../InteractionRange"
@onready var hand = $Hand

var rotation_power = 1
var picked_object = null
const PULL_POWER = 15
const INTERACTION_RANGE = 4.0

func _process(delta):
	handle_interaction()

func handle_interaction():
	if Input.is_action_just_pressed("interact"):
		if picked_object:
			remove_object()
		else:
			grab_object()

	if picked_object:
		check_drop_distance()
		pull_object_to_hand()

func grab_object():
	var collider = interaction_range.get_collider()
	if collider and collider is RigidBody3D:
		picked_object = collider
		picked_object.set_collision_mask_value(2, false)

func pull_object_to_hand():
	if picked_object:
		var a = picked_object.global_transform.origin
		var b = hand.global_transform.origin
		picked_object.linear_velocity = (b - a) * PULL_POWER

func check_drop_distance():
	if picked_object:
		if picked_object.global_transform.origin.distance_to(global_transform.origin) > INTERACTION_RANGE:
			remove_object()

func remove_object():
	if picked_object:
		picked_object.set_collision_mask_value(2, true)
		picked_object = null
