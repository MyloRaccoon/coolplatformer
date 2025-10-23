extends Sprite2D

enum Dir {
	UP, RIGHT, DOWN, LEFT
}

@export var dir: Dir

@onready var label = $Label

var action: String

func _ready() -> void:
	match dir:
		Dir.UP: 
			label.text = '▲'
			action = 'ui_up'
		Dir.RIGHT: 
			label.text = '►'
			action = 'ui_right'
		Dir.DOWN : 
			label.text = '▼'
			action = 'ui_down'
		Dir.LEFT: 
			label.text = '◄'
			action = 'ui_left'

func _input(event: InputEvent) -> void:
	if event.is_action_pressed(action):
		modulate = Color8(255, 255, 255, 255)
	elif event.is_action_released(action):
		modulate = Color8(255, 255, 255, 140)
