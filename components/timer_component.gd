extends Component
class_name TimerComponent

enum Types {
	COUNTDOWN,
	CLOCK
}
## Defines the type of timer you want, either a countdown or a clock
@export var type: Types = Types.COUNTDOWN

## If the [member type] is countdown then this is the time left to reach zero 
## Otherwise is in how much time it starts
@export var time: float = 0.0

@export var past_zero: bool = false
# var time_passed: float = 0.0

@export var label: Label

var minutes: int = 0
var seconds: float = 0
var milliseconds: float = 0.0

var minute_passed_gate: bool = true
var second_passed_gate: bool = true
var millisecond_passed_gate: bool = true

signal minute_passed
signal second_passed
signal millisecond_passed

func _process(delta):
	if not enabled: return

	match type:
		Types.CLOCK:
			if not past_zero and time >= 0.0: return
			time += delta
		Types.COUNTDOWN:
			if not past_zero and time <= 0.0: return
			time -= delta
	var old_seconds = seconds
	seconds = fmod(time, 60)

	if int(seconds) % 60 == 0 and second_passed_gate:
		second_passed.emit()
		second_passed_gate = false
		print("Second passed")
	else:
		second_passed_gate = true

	# else:
	# 	second_passed_gate = true

	label.text = str(seconds)
	
# var time_left: float = 0.0: set = set_time_left

# func set_time_left(val: float) -> void:
# 	time_left = val
# 	minutes = int(val / 60)
# 	seconds = int(val) % 60
# 	# milliseconds = Engine.get_process_frames()
