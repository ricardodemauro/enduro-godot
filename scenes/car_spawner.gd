extends Node2D

signal car_passed

const POOL_SIZE := 10
const SCREEN_HEIGHT := 600.0
const SCREEN_WIDTH := 640.0
const ROAD_LEFT := 100.0
const ROAD_RIGHT := 540.0
const SPAWN_Y := -30.0

var _pool: Array = []
var _player: CharacterBody2D
var _spawn_interval: float = 2.0
var _spawn_timer: float = 0.0

func _ready() -> void:
	var car_scene := load("res://scenes/enemy_car.tscn")
	for i in POOL_SIZE:
		var car = car_scene.instantiate()
		car.visible = false
		car.set_meta("active", false)
		car.set_meta("passed", false)
		add_child(car)
		_pool.append(car)

func setup(player: CharacterBody2D) -> void:
	_player = player
	for car in _pool:
		car.body_entered.connect(func(_body): _player.on_hit())

func set_difficulty(day: int) -> void:
	_spawn_interval = maxf(0.4, 2.0 - (day - 1) * 0.15)

func _process(delta: float) -> void:
	_spawn_timer += delta
	if _spawn_timer >= _spawn_interval:
		_spawn_timer = 0.0
		_spawn_car()

	for car in _pool:
		if not car.get_meta("active"):
			continue
		car.position.y += GameManager.scroll_speed * delta

		# Pass detection
		if not car.get_meta("passed") and _player and car.position.y > _player.position.y + 24.0:
			car.set_meta("passed", true)
			GameManager.register_pass()
			car_passed.emit()

		# Recycle off-screen
		if car.position.y > SCREEN_HEIGHT + 40.0:
			_deactivate(car)

func _spawn_car() -> void:
	for car in _pool:
		if not car.get_meta("active"):
			car.position = Vector2(randf_range(ROAD_LEFT, ROAD_RIGHT), SPAWN_Y)
			car.set_meta("active", true)
			car.set_meta("passed", false)
			car.visible = true
			return

func _deactivate(car: Node2D) -> void:
	car.visible = false
	car.set_meta("active", false)
