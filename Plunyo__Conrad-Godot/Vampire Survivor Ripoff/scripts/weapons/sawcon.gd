extends Node2D

@onready var hit_range = $HitRange
@onready var timer = $Timer

# Saws
@onready var gayming = $SawSpinAnchor/Saws/Sawblade
@onready var sawblade_2 = $SawSpinAnchor/Saws/Sawblade2
@onready var sawblade_3 = $SawSpinAnchor/Saws/Sawblade3
@onready var sawblade_4 = $SawSpinAnchor/Saws/Sawblade4
@onready var sawblade_5 = $SawSpinAnchor/Saws/Sawblade5
@onready var sawblade_6 = $SawSpinAnchor/Saws/Sawblade6
@onready var sawblade_7 = $SawSpinAnchor/Saws/Sawblade7
@onready var sawblade_8 = $SawSpinAnchor/Saws/Sawblade8
@onready var saw_spin_anchor = $SawSpinAnchor
@onready var animations = $Animations

var sawblades = [sawblade, sawblade_2, sawblade_3, sawblade_4, sawblade_5, sawblade_6, sawblade_7, sawblade_8, ]

var spin_speed = 3
var saw_spin_speed = 5
var lifetime = 60

func _ready():
	animations.play("saw")
	SoundMgr.play("sawing")
	timer.timeout.connect(_on_timer_timeout)
	timer.start()

func _process(delta):
	global_position = lerp(global_position, get_global_mouse_position(), 0.02)

	spin_saws()

func _on_timer_timeout():
	for body in hit_range.get_overlapping_bodies():
		if body.is_in_group("zombie"):
			body.health -= 5  # Apply 5 HP damage
		elif body.is_in_group("player"):
			body.health -= 2

func spin_saws():
	saw_spin_anchor.rotate(deg_to_rad(spin_speed))
	gayming.rotate(deg_to_rad(saw_spin_speed))
	sawblade_2.rotate(deg_to_rad(saw_spin_speed))
	sawblade_3.rotate(deg_to_rad(saw_spin_speed))
	sawblade_4.rotate(deg_to_rad(saw_spin_speed))
	sawblade_5.rotate(deg_to_rad(saw_spin_speed))
	sawblade_6.rotate(deg_to_rad(saw_spin_speed))
	sawblade_7.rotate(deg_to_rad(saw_spin_speed))
	sawblade_8.rotate(deg_to_rad(saw_spin_speed))


func _on_animations_animation_finished(anim_name):
	if anim_name == "saw" or "saw_stop":
		Utils.sawcon_active = false
		SoundMgr.stop("sawing")
		queue_free()
