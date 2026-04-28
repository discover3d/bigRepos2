extends CanvasLayer


@export_file("*.json") var d_file

var dialogue = []

func _ready() -> void:
	start()

func start():
	dialogue = load_dialogue()
	print(dialogue)

	#$NinePatchRect/Name.text = dialogue[0]["name"]
	#$NinePatchRect/Chat.text = dialogue[0]["text"]

func load_dialogue():
	var file = FileAccess.open("res://dialogue/npc dialogue/npc.json", FileAccess.READ)
	var content = JSON.parse_string(file.get_as_text())
	return content
