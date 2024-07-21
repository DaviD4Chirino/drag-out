extends Node2D
class_name Level

static var is_paused: bool = false

func _ready() -> void:
	g.current_level = self
	SignalBus.last_block_destroyed.connect(_on_last_block_destroyed)

func _on_last_block_destroyed() -> void:
	get_tree().quit()
	pass

static func pause() -> void:
	is_paused = true
	Utility.pause_game()

static func resume() -> void:
	is_paused = false
	Utility.resume_game()

static func restart() -> void:
	is_paused = false
	Utility.restart_game()
