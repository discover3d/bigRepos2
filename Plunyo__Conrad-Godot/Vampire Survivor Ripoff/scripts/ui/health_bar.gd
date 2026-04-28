extends TextureProgressBar

@onready var player_bar = preload("res://assets/ui/player_hp_progress.png")

# Called when the node enters the scene tree for the first time.
func _ready():
	if get_parent().is_in_group("player"):
		texture_progress = player_bar
