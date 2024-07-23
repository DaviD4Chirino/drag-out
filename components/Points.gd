extends Component
class_name PointsComponent

enum Methods {
	ADD,
	SUBTRACT
}

@export var amount: int = 0
@export var method: Methods = Methods.ADD

signal points_added(amt: int)
signal points_subtracted(amt: int)

func send_points(_amount: int=amount, _method: Methods=method) -> void:
	match method:
		Methods.ADD:
			PointsManager.add_points(_amount)
			points_added.emit(_amount)
		Methods.SUBTRACT:
			PointsManager.subtract_points(_amount)
			points_subtracted.emit(_amount)

# func add_points(amt)