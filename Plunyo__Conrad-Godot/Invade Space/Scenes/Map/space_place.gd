extends Node


func _ready():
	await get_tree().create_timer(2).timeout
	EnemyManager.spawn_blob()
