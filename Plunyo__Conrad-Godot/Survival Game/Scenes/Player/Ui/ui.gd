extends CanvasLayer


@onready var crosshair = $Crosshair

func toggle_crosshair():
	crosshair.visible = not crosshair.visible
