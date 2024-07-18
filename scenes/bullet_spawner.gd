extends Marker2D
class_name BulletSpawner
# @onready var BulletScene = preload ("res://scenes/bullet.tscn")
# @onready var EnemyBulletScene = preload ("res://scenes/enemy_bullet.tscn")

## Whether or not extra stats affect this 
@export var extra_stats: bool = true

##Deploy data
@export var data: BulletSpawnerData
@onready var direction: Vector2 = data.direction

# var shot: int = 0
var t: float = 0.0
var start_shooting: bool = true

signal last_shot
signal shooting

func shoot():
	# if we want to add more shots programmatically we can lower shot, so
	# If is negative is effectively that many extra shots
	var shot = 0
	shooting.emit()
	while shot < data.shots:
		shooting.emit()

		direction = direction.rotated(
			deg_to_rad(data.rotate_each_shot * (shot + 1))
		)
		deploy_bullets()
		shot += 1
		if shot == data.shots:
			last_shot.emit()

		await get_tree().create_timer(data.delay_between_shots, false).timeout

func deploy_bullets():
	var bullets: int = data.number_of_bullets
	var _spread: Array[float] = calculate_bullet_spread(
			bullets,
			data.spread
	)
	for deg in _spread:
		create_bullet(deg_to_rad(deg))

func create_bullet(rotation_deg: float):
	var bullet_instance = data.bullet_scene.instantiate()

	bullet_instance.direction = direction.rotated(rotation_deg)
	bullet_instance.global_position = global_position
	get_tree().root.call_deferred("add_child", bullet_instance)

func calculate_bullet_spread(bullets: int, spread: float) -> Array[float]:
	var step: float = (spread * 2) / (bullets - 1)
	var bulletPositions: Array[float] = []

	if bullets <= 1:
		bulletPositions.append(spread)
		return bulletPositions

	for i in bullets:
		var bulletValue: float = -spread + (step * i)
		bulletPositions.append(bulletValue)

	return bulletPositions