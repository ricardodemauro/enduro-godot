extends CharacterBody2D

signal crashed

const MIN_SPEED := 60.0
const MAX_SPEED := 300.0
const ACCEL := 80.0
const BRAKE := 120.0
const LATERAL_SPEED := 180.0
const INVINCIBILITY_DURATION := 2.0
const ROAD_LEFT := 80.0
const ROAD_RIGHT := 560.0

var speed: float = MIN_SPEED
var is_crashed: bool = false

var _invincibility_timer: float = 0.0

func _physics_process(delta: float) -> void:
	if is_crashed:
		_invincibility_timer -= delta
		if _invincibility_timer <= 0.0:
			is_crashed = false
		return

	# Throttle
	if Input.is_action_pressed("ui_up"):
		speed = minf(speed + ACCEL * delta, MAX_SPEED)
	elif Input.is_action_pressed("ui_down"):
		speed = maxf(speed - BRAKE * delta, MIN_SPEED)

	# Lateral movement
	var dx := 0.0
	if Input.is_action_pressed("ui_left"):
		dx = -LATERAL_SPEED
	elif Input.is_action_pressed("ui_right"):
		dx = LATERAL_SPEED

	velocity = Vector2(dx, 0.0)
	move_and_slide()
	position.x = clampf(position.x, ROAD_LEFT, ROAD_RIGHT)

	GameManager.scroll_speed = speed
	AudioManager.set_engine_speed(speed, MIN_SPEED, MAX_SPEED)

func on_hit() -> void:
	if is_crashed:
		return
	is_crashed = true
	speed = MIN_SPEED
	_invincibility_timer = INVINCIBILITY_DURATION
	crashed.emit()
