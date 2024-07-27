extends Node2D
class_name Level

static var is_paused: bool = false

func _ready() -> void:
	g.current_level = self
	SignalBus.last_block_destroyed.connect(end_game)
	SignalBus.played_died.connect(end_game)
	SignalBus.player_initial_movement.connect(
		func():
			SignalBus.level_started.emit()
	)

func end_game():
	await get_tree().create_timer(2.0).timeout
	get_tree().quit()

static func pause() -> void:
	is_paused = true
	Utility.pause_game()

static func resume() -> void:
	is_paused = false
	Utility.resume_game()

static func restart() -> void:
	is_paused = false
	Utility.restart_game()
