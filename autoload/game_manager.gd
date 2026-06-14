extends Node

enum Condition { DAWN, DAY, DUSK, NIGHT, SNOW }

signal condition_changed(condition: Condition)
signal game_over()

const QUOTA_BASE := 200
const QUOTA_STEP := 100
const CONDITION_DURATION := 30.0  # seconds per condition, tune during playtesting
const HIGH_SCORE_PATH := "user://highscore.cfg"

var current_day: int = 1
var pass_count: int = 0
var total_passes: int = 0
var current_condition: Condition = Condition.DAWN
var high_score: int = 0
var scroll_speed: float = 0.0

var _condition_timer: float = 0.0
var _condition_index: int = 0
var _running: bool = false

func _ready() -> void:
	_load_high_score()

func get_quota() -> int:
	return QUOTA_BASE + (current_day - 1) * QUOTA_STEP

func start_game() -> void:
	current_day = 1
	pass_count = 0
	total_passes = 0
	_condition_index = 0
	current_condition = Condition.DAWN
	_condition_timer = 0.0
	_running = true
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func register_pass() -> void:
	pass_count += 1
	total_passes += 1
	if pass_count >= get_quota():
		_advance_day()

func _advance_day() -> void:
	current_day += 1
	pass_count = 0
	_condition_index = 0
	current_condition = Condition.DAWN
	_condition_timer = 0.0
	condition_changed.emit(current_condition)

func trigger_game_over() -> void:
	_running = false
	_save_high_score()
	game_over.emit()
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")

func _process(delta: float) -> void:
	if not _running:
		return
	_condition_timer += delta
	if _condition_timer >= CONDITION_DURATION:
		_condition_timer = 0.0
		_condition_index += 1
		if _condition_index >= Condition.size():
			# Full day cycle elapsed without meeting quota
			trigger_game_over()
			return
		current_condition = _condition_index as Condition
		condition_changed.emit(current_condition)

func _load_high_score() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(HIGH_SCORE_PATH) == OK:
		high_score = cfg.get_value("score", "high_score", 0)

func _save_high_score() -> void:
	if current_day > high_score:
		high_score = current_day
		var cfg := ConfigFile.new()
		cfg.set_value("score", "high_score", high_score)
		cfg.save(HIGH_SCORE_PATH)
