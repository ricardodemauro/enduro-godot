extends Node2D

const SCREEN_WIDTH := 640.0
const SCREEN_HEIGHT := 600.0
const ROAD_LEFT := 100.0
const ROAD_RIGHT := 540.0
const CURVE_SPEED := 0.0003
const CURVE_AMPLITUDE := 40.0
const DASH_HEIGHT := 30.0
const DASH_GAP := 30.0

const ROAD_COLORS := {
	GameManager.Condition.DAWN:  Color(0.4, 0.35, 0.3),
	GameManager.Condition.DAY:   Color(0.45, 0.45, 0.45),
	GameManager.Condition.DUSK:  Color(0.35, 0.25, 0.2),
	GameManager.Condition.NIGHT: Color(0.1, 0.1, 0.15),
	GameManager.Condition.SNOW:  Color(0.85, 0.88, 0.92),
}

const SKY_COLORS := {
	GameManager.Condition.DAWN:  Color(0.9, 0.6, 0.4),
	GameManager.Condition.DAY:   Color(0.4, 0.65, 1.0),
	GameManager.Condition.DUSK:  Color(0.7, 0.3, 0.15),
	GameManager.Condition.NIGHT: Color(0.03, 0.03, 0.1),
	GameManager.Condition.SNOW:  Color(0.7, 0.75, 0.85),
}

var _curve_x: float = 0.0
var _dash_offset: float = 0.0
var _road_color: Color = ROAD_COLORS[GameManager.Condition.DAY]
var _sky_color: Color = SKY_COLORS[GameManager.Condition.DAY]

func _ready() -> void:
	set_condition(GameManager.current_condition)
	GameManager.condition_changed.connect(set_condition)

func _process(delta: float) -> void:
	_curve_x = sin(Time.get_ticks_msec() * CURVE_SPEED) * CURVE_AMPLITUDE
	_dash_offset = fmod(_dash_offset + GameManager.scroll_speed * delta, DASH_HEIGHT + DASH_GAP)
	queue_redraw()

func _draw() -> void:
	# Sky
	draw_rect(Rect2(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT), _sky_color)

	# Road surface
	var road_left := ROAD_LEFT + _curve_x
	var road_right := ROAD_RIGHT + _curve_x
	draw_rect(Rect2(road_left, 0, road_right - road_left, SCREEN_HEIGHT), _road_color)

	# Centre dashes
	var dash_x := (road_left + road_right) / 2.0 - 2.0
	var y := -_dash_offset
	while y < SCREEN_HEIGHT:
		draw_rect(Rect2(dash_x, y, 4.0, DASH_HEIGHT), Color.WHITE)
		y += DASH_HEIGHT + DASH_GAP

func set_condition(condition: GameManager.Condition) -> void:
	_road_color = ROAD_COLORS[condition]
	_sky_color = SKY_COLORS[condition]
	queue_redraw()
