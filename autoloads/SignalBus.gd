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
signal player_initial_movement
signal played_died

## Blocks Signals
signal last_block_destroyed

## Timer signals
signal timer_low
signal timer_timeout
signal timer_started

## Level signals

signal level_started

##use this to check if the signal was emitted
func test_signal():
	print("p stop")
