extends Marker2D
@export var label: Label = null

@export var life_time: float = 0.2
var t: float = 0.0

var speed: float = 20.0

@export var frequency: float = 1.0
@export var amplitude: float = 1.0
@export var text: String = "":
	set(value):
		if !label: return
		text = value
		label.text = text

@export var rainbow: bool = false
##Lower the faster
var rainbow_speed: float = 0.01

var color = Color.BLACK

func _ready():
	Messages.deployed_messages.append(self)

func _process(delta):
	
	position += (Vector2.UP * speed) * delta

	# position.x += Utils.get_sinwave(t, amplitude, frequency) * delta

	if rainbow:
		color = Color.from_hsv(t * rainbow_speed, 1, 1)
		label.label_settings.font_color = color
	
	t += delta
	
	if t > life_time:
		destroy()
		set_process(false)

func destroy() -> void:
	# Messages.deployed_messages.erase(self)
	queue_free()
	pass
