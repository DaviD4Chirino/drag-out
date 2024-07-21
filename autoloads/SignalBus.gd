extends Node
##Put all your signals here

func _ready():
	process_mode = PROCESS_MODE_ALWAYS
	player_stopped.connect(test_signal)

## Engine State Signals
signal game_paused
signal game_resumed
signal game_restarted
signal level_restarted
##

signal player_stopped()

## Blocks Signals
signal last_block_destroyed

##use this to check if the signal was emitted
func test_signal():
	print("p stop")
