extends StaticBody2D
class_name Block
# TODO: Add point system
static var total_blocks: Array[Block] = []

func _ready() -> void:
	self.total_blocks.append(self)

func die() -> void:
	self.total_blocks.erase(self)

	if total_blocks.size() == 0:
		SignalBus.last_block_destroyed.emit()
		
	queue_free()
