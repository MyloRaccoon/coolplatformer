extends Node

var levels = [
	"res://scenes/level_1.tscn",
	"res://scenes/level_2.tscn",
	"res://scenes/level_3.tscn",
	"res://scenes/end.tscn"
]
var level_index = 0

var player: Player
var death_count = 0

func _ready() -> void:
	if get_tree().current_scene is Level:
		load_player()
	get_tree().node_added.connect(_on_node_added)

func _on_node_added(node):
	if node == get_tree().current_scene and node is Level:
		load_player()

func load_player():
	var level: Level = get_tree().current_scene
	player = load("res://scenes/player.tscn").instantiate()
	player.position = level.spawn_point
	level.add_child(player)
	
func next_level():
	level_index += 1
	call_deferred('load_level')
	
func load_level():
	get_tree().change_scene_to_file(levels[level_index])
