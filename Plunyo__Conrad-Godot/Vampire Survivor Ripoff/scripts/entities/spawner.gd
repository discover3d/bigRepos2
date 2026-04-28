extends Node2D

# Exported Variables
@export var spawning = true

# Internal Variables
var spawn_time = 3
var can_spawn = false
var last_spawned_zombie_count = 0
var dead_zombie_count = 0  # Track the number of dead zombies

# Preloaded Resources
var zombie_scene = preload("res://scenes/entities/zombie.tscn")
var zombie_script = load("res://scripts/entities/zombie.gd")

# Onready Variables
@onready var spawn_timer = $Timer
@onready var spawn_range = $SpawnRange

func _ready():
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	spawn_timer.start(spawn_time)

func _on_spawn_timer_timeout():
	if can_spawn and spawning:
		_spawn_zombies()

func _spawn_zombies():
	var extra_zombies = int(Utils.TD_zombies / 10)
	for i in range(1 + extra_zombies):
		var new_zombie = zombie_scene.instantiate()
		new_zombie.global_position = Vector2(randf_range(-1000, 1000), randf_range(-1000, 1000))
		new_zombie.set_script(zombie_script)
		#new_zombie.connect("died", self, "_on_zombie_died")  # Connect the died signal
		add_child(new_zombie)
	dead_zombie_count = 0  # Reset the count after spawning

func _on_zombie_died():
	dead_zombie_count += 1

func _on_spawn_range_body_entered(body):
	if body.is_in_group("player"):
		can_spawn = true

func _on_spawn_range_body_exited(body):
	if body.is_in_group("player"):
		can_spawn = false
