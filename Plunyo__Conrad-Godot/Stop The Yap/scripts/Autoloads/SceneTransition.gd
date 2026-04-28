extends CanvasLayer

@onready var animationPlayer = $AnimationPlayer

func change_scene(target: String) -> void:
	if target == "quit":
		animationPlayer.play('dissolve')
		await animationPlayer.animation_finished
		get_tree().quit()

		return

	animationPlayer.play('dissolve')
	await animationPlayer.animation_finished
	get_tree().change_scene_to_file(target)
	animationPlayer.play_backwards("dissolve")
