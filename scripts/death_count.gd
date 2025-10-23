extends Label

func _process(_delta: float) -> void:
	text = 'deaths: ' + str(Global.death_count)
