extends Node2D

func _on_quit_button_pressed():
	SceneTransitions.change_scene("quit")


func _on_play_button_pressed():
	SceneTransitions.change_scene("res://scenes/map/MainLobby.tscn")
