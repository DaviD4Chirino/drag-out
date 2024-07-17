extends Component
## Modifies the Engine.time_scale to slow down the engine
class_name TimeScaleComponent

## A scale of 1 is no slow down, 2 means double speed
@export_range(0.0, 2.0) var time_scale: float = 0.5

signal time_scale_changed(time_scale)
signal engine_slowed_down(time_scale: float)
signal engine_sped_up(time_scale: float)
signal time_scale_restored

func scale_time(_time_scale: float=time_scale) -> void:
	var old_time_scale: float = Engine.time_scale
	Engine.time_scale = _time_scale
	time_scale_changed.emit(_time_scale)

	if old_time_scale > _time_scale:
		engine_slowed_down.emit(_time_scale)
	if old_time_scale < _time_scale:
		engine_sped_up.emit(_time_scale)
	
	if Engine.time_scale == 1.0:
		time_scale_restored.emit()

func restore_time() -> void:
	Engine.time_scale = 1.0
	time_scale_changed.emit(1.0)
	time_scale_restored.emit()

# func slow_time()
