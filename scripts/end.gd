extends CanvasLayer

@onready var death_count = $death_count

func _ready() -> void:
	death_count.text = "you're dead " + str(Global.death_count) + " times"
