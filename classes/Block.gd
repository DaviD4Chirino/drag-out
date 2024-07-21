extends StaticBody2D
class_name Block

static var total_blocks: Array[Block] = []

func _ready() -> void:
	total_blocks.append(self)