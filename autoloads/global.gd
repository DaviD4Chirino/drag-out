extends Node
##Autoload global script, access it as g

var playground: Node2D
var current_level: Level
var player: Player

func _ready():
	process_mode = PROCESS_MODE_ALWAYS
