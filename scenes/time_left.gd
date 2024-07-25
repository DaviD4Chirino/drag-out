extends Node2D

var minutes: int = 0
var seconds: int = 0
var milliseconds: float = 0.0

func _on_e_timer_every_second() -> void:
	print("second")
	pass # Replace with function body.

func _on_e_timer_every_time(time_left: int) -> void:
	print(time_left)
	pass # Replace with function body.

func _on_e_timer_every_milisecond() -> void:
	var time: float = %ETimer.time_left
	# print(time)
	minutes = int(time / 60)
	seconds = int(time) % 60
	milliseconds = fmod(time, 1)

	%Label.text = "%02d:%04.1f" % [minutes, (seconds + milliseconds)] # if time >= 0 else (

func _on_e_timer_timeout() -> void:
	pass # Replace with function body.
	print("Timeout")
