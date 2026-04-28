extends Control

@onready var start_button = $StartButton
@onready var quit_button = $QuitButton
@onready var selector = $Selector

@onready var buttons = [start_button, quit_button]

const SELECTOR_SPEED = 0.1
const MOUSE_SELECTOR_SPEED = 0.1

var current_index = 0

func _process(delta):
	if Input.is_action_just_pressed("up"):
		move_selected(-1)
	if Input.is_action_just_pressed("down"):
		move_selected(1)
	if Input.is_action_just_pressed("left"):
		move_selected(-1)
	if Input.is_action_just_pressed("right"):
		move_selected(1)
	
	if Input.is_action_just_pressed("select"):
		if current_index == 0:
			press_button("res://scenes/main.tscn")
		elif current_index == 1:
			press_button("quit")

func move_selected(value):
	current_index = (current_index + value + buttons.size()) % buttons.size()
	update_selector(selector, buttons[current_index], SELECTOR_SPEED)

func _on_start_button_mouse_entered():
	current_index = 0
	update_selector(selector, buttons[current_index], MOUSE_SELECTOR_SPEED)

func _on_quit_button_mouse_entered():
	current_index = 1
	update_selector(selector, buttons[current_index], MOUSE_SELECTOR_SPEED)

func update_selector(selector, target_button, speed):
	var pos_tween = create_tween()
	var size_tween = create_tween()
	
	pos_tween.set_ease(Tween.EASE_IN_OUT)
	size_tween.set_ease(Tween.EASE_IN_OUT)
	
	pos_tween.tween_property(selector, "position", target_button.position, speed).set_trans(Tween.TRANS_QUAD)
	size_tween.tween_property(selector, "size", target_button.size, speed).set_trans(Tween.TRANS_QUAD)

func press_button(new_scene):
	if new_scene == "quit": get_tree().quit(); return
	
	SceneTransitions.change_scene(new_scene)

func _on_start_button_pressed():
	press_button("res://scenes/main.tscn")


func _on_quit_button_pressed():
	press_button("quit")
