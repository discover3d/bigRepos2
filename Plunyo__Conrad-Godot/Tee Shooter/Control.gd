extends Control

@onready var start_button = $StartGame
@onready var background = $Background

# Called when the node enters the scene tree for the first time.
func _ready():
	start_button.text = "Start Game"
	background.size = get_viewport().size


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_start_game_button_up():
	get_tree().change_scene_to_file("res://scenes/arena.tscn")
