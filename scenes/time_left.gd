extends ETimer

var minutes: int = 0
var seconds: int = 0
var milliseconds: float = 0.0

func _ready() -> void:
	super()
	self.every_millisecond.connect(update_label)
	self.timeout.connect(_on_e_timer_timeout)
	SignalBus.played_died.connect(self.stop)
	update_label()
	await SignalBus.level_started
	start()

func _process(delta: float) -> void:
	super(delta)
	if not g.player: return
	var player_screen_pos: Vector2 = g.player.get_global_transform_with_canvas()[2]
	print(player_screen_pos)

func _on_e_timer_every_second() -> void:
	pass # Replace with function body.

func _on_e_timer_every_milisecond() -> void:
	update_label()

func update_label() -> void:
	%Label.text = (
		"%02d:%04.1f" % get_time()
	) if time_left >= 0.0 else (
		"00:00.0"
	)

func _on_e_timer_timeout() -> void:
	print("Timeout")

func get_time() -> Array:
	var time: float = time_left
	# print(time)
	minutes = int(time / 60)
	seconds = int(time) % 60
	milliseconds = fmod(time, 1)

	return [minutes, (seconds + milliseconds)]
