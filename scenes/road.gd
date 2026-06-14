extends Node2D

const SCREEN_HEIGHT := 600.0
const CURVE_SPEED := 0.0003
const CURVE_AMPLITUDE := 40.0

# Condition → modulate color (sky/road tint)
const CONDITION_COLORS := {
	GameManager.Condition.DAWN:  Color(1.0, 0.7, 0.5),
	GameManager.Condition.DAY:   Color(1.0, 1.0, 1.0),
	GameManager.Condition.DUSK:  Color(0.8, 0.5, 0.3),
	GameManager.Condition.NIGHT: Color(0.1, 0.1, 0.3),
	GameManager.Condition.SNOW:  Color(0.9, 0.95, 1.0),
}

var _strip_a: Sprite2D
var _strip_b: Sprite2D

func _ready() -> void:
	_strip_a = $StripA
	_strip_b = $StripB
	_strip_b.position.y = -SCREEN_HEIGHT
	GameManager.condition_changed.connect(set_condition)

func _process(delta: float) -> void:
	var shift := GameManager.scroll_speed * delta
	var curve_x := sin(Time.get_ticks_msec() * CURVE_SPEED) * CURVE_AMPLITUDE

	for strip in [_strip_a, _strip_b]:
		strip.position.y += shift
		strip.position.x = curve_x
		if strip.position.y >= SCREEN_HEIGHT:
			strip.position.y -= SCREEN_HEIGHT * 2.0

func set_condition(condition: GameManager.Condition) -> void:
	var color: Color = CONDITION_COLORS[condition]
	_strip_a.modulate = color
	_strip_b.modulate = color
