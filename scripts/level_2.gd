extends Level

@onready var elevator = $elevator

var elevator_speed = -5

func _process(_delta: float) -> void:
	elevator.position.y += elevator_speed
	if elevator.position.y >= 554:
		elevator.position.y = 554
		elevator_speed *= -1
	elif elevator.position.y <= 352:
		elevator.position.y = 352
		elevator_speed *= -1
