extends Control

func _ready():
	visible = false

func _process(delta):
	if Input.is_action_just_pressed("pause") and !get_tree().paused:
		visible = true
		get_tree().paused = true
	elif Input.is_action_just_pressed("pause") and get_tree().paused:
		visible = false
		get_tree().paused = false


func _on_resume_pressed():
	get_tree().paused = false
	visible = false


func _on_restart_pressed():
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/map.tscn")


func _on_quit_pressed():
	visible = false
	get_tree().paused = false
	get_tree().quit()
