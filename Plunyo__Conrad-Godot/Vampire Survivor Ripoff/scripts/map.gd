extends Node2D

func _ready():
	Utils.curr_scene = "res://scenes/map.tscn"
	SoundMgr.play("game_music")
