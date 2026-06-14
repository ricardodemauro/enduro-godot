extends Node2D

@onready var _hud: CanvasLayer = $HUD
@onready var _car_spawner = $CarSpawner
@onready var _player = $Player

func _ready() -> void:
	_car_spawner.setup(_player)
	_car_spawner.set_difficulty(GameManager.current_day)
	GameManager.condition_changed.connect(_on_condition_changed)
	_player.crashed.connect(_on_player_crashed)
	AudioManager.play_music(GameManager.current_condition)
	_update_hud()

func _process(_delta: float) -> void:
	_update_hud()

func _update_hud() -> void:
	_hud.get_node("Control/LabelPasses").text = "%d / %d" % [GameManager.pass_count, GameManager.get_quota()]
	_hud.get_node("Control/LabelDay").text = "DAY %d" % GameManager.current_day
	_hud.get_node("Control/LabelCondition").text = GameManager.Condition.keys()[GameManager.current_condition]

func _on_condition_changed(condition: GameManager.Condition) -> void:
	_car_spawner.set_difficulty(GameManager.current_day)
	_update_hud()

func _on_player_crashed() -> void:
	AudioManager.play_sfx("crash")
