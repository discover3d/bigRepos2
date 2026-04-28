extends Control


@onready var select_range: Area2D = $SelectRange
@onready var collider: CollisionShape2D = $SelectRange/Collider
@onready var tower_menu: Panel = $TowerMenu
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var button: Button = $TowerMenu/Button
@onready var coin_counter: RichTextLabel = $CoinCounter

var menu_is_down = false
var drag = false

func _process(delta: float) -> void:
	coin_counter.text = "Coins: " + str(Main.coins)

func _on_select_range_body_entered(body: Node2D) -> void:
	if body.is_in_group("Tower"):
		collider.debug_color = Color.RED

func _on_select_range_body_exited(body: Node2D) -> void:
	collider.debug_color = Color.ROYAL_BLUE

func _on_button_pressed() -> void:
	menu_is_down = !menu_is_down

	if menu_is_down and !animation_player.is_playing():
		animation_player.play("MenuSlideDown")
	else:
		animation_player.play_backwards("MenuSlideDown")
