extends Node

@onready var weapon_switch = $WeaponSwitch

func play(noise):
	match noise:
		"weapon_switch":
			weapon_switch.play()
