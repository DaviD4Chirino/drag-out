extends Node
class_name Points

var points: int = 0: set = set_points

signal points_changed(total_points: int)
signal points_added(amt: int)
signal points_subtracted(amt: int)

func add_points(amt: int) -> int:
	self.points += amt
	return points

func subtract_points(amt: int) -> int:
	self.points -= amt
	return points

func set_points(val: int) -> void:
	var old_points = points
	points = val

	if old_points > points:
		points_subtracted.emit(points)
	
	if old_points < points:
		points_added.emit(points)
	
	points_changed.emit(points)