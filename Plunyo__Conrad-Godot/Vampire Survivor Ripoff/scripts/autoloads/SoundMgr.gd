extends Node2D

@onready var zombie_death = $zombie_death
@onready var zombie_hurt_1 = $zombie_hurt1
@onready var zombie_hurt_2 = $zombie_hurt2
@onready var player_hurt = $player_hurt
@onready var game_music = $game_music
@onready var sawcon_equip = $sawcon_equip
@onready var sword_equip = $sword_equip
@onready var sword_attack = $sword_attack
@onready var sawing = $sawing

func play(noise):
	if noise == "zombie_death":
		zombie_death.play()
	elif noise == "zombie_hurt":
		var sound = randi_range(1, 2)
		if sound == 1:
			zombie_hurt_1.play()
		elif sound == 2:
			zombie_hurt_2.play()
	elif noise == "player_hurt":
		player_hurt.play()
	elif noise == "sawcon_equip":
		sawcon_equip.play()
	elif noise == "game_music":
		game_music.play()
	elif noise == "sword_equip":
		sword_equip.play()
	elif noise == "sword_attack":
		sword_attack.play()
	elif noise == "sword_attack":
		sword_attack.play()
	elif noise == "sawing":
		sawing.play()

func stop(noise):
	if noise == "zombie_death":
		zombie_death.stop()
	elif noise == "zombie_hurt_1":
		zombie_hurt_1.stop()
	elif noise == "zombie_hurt_2":
		zombie_hurt_2.stop()
	elif noise == "player_hurt":
		player_hurt.stop()
	elif noise == "sawcon_equip":
		sawcon_equip.stop()
	elif noise == "game_music":
		game_music.stop()
	elif noise == "sword_equip":
		sword_equip.stop()
	elif noise == "sword_attack":
		sword_attack.stop()
	elif noise == "sawing":
		sawing.stop()

