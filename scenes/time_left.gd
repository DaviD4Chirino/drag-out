extends Node2D

enum Position {
	TOP,
	BOTTOM
}

@export var current_position: Position = Position.TOP:
	set(val):
		current_position = val

		match current_position:
			Position.TOP:
				$Container.position.y = 0
				
			Position.BOTTOM:
				$Container.position.y = 226

var minutes: int = 0
var seconds: int = 0
var milliseconds: float = 0.0

func _ready() -> void:
	# match current_position:
	# 	Position.TOP:
	# 		$Container.position.y = 226
			
	# 	Position.BOTTOM:
	# 		$Container.position.y = 0

	# %ETimer.timeout.connect(_on_e_timer_timeout)
	SignalBus.played_died.connect( %ETimer.stop)
	SignalBus.last_block_destroyed.connect( %ETimer.stop)

	update_label()
	# await SignalBus.level_started
	%ETimer.start()

func _process(_delta: float) -> void:
	
	# if not g.player: return
	# var player_screen_pos: Vector2 = g.player.get_global_transform_with_canvas()[2]
	# print(player_screen_pos)
	pass

func update_label() -> void:
	%Label.text = (
		"%02d:%04.1f" % get_time()
	) if %ETimer.time_left >= 0.0 else (
		"00:00.0"
	)

func get_time() -> Array:
	var time: float = %ETimer.time_left
	# print(time)
	minutes = int(time / 60)
	seconds = int(time) % 60
	milliseconds = fmod(time, 1)

	return [minutes, (seconds + milliseconds)]

func move_to_bottom() -> void:
	if current_position == Position.BOTTOM: return
	%TopScreen.set_deferred("monitoring", false)
	%BottomScreen.set_deferred("monitoring", true)
	
	%Anim.play(&"slide_out_to_left")
	await %Anim.animation_finished
	self.current_position = Position.BOTTOM

	%Anim.play(&"slide_in_left")

func move_to_top() -> void:
	if current_position == Position.TOP: return

	%TopScreen.set_deferred("monitoring", true)
	%BottomScreen.set_deferred("monitoring", false)
	%Anim.play(&"slide_out_to_left")

	await %Anim.animation_finished
	self.current_position = Position.TOP

	%Anim.play(&"slide_in_left")