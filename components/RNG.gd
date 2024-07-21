extends Component
class_name RNGComponent

@export_range(0.0, 1.0) var min_value: float = 0.0
@export_range(0.0, 1.0) var max_value: float = 1.0

signal range_generated(number: float)

func _enter_tree() -> void:
	assert(min_value <= max_value, "Min should be less than Max")

func get_range(_min: float=min_value, _max: float=max_value) -> float:
	var generated: float = randf_range(min_value, max_value)
	range_generated.emit(generated)
	return generated
