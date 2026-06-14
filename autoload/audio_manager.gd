extends Node

const MUSIC_TRACKS := {
	GameManager.Condition.DAWN: "res://audio/music_dawn.ogg",
	GameManager.Condition.DAY: "res://audio/music_day.ogg",
	GameManager.Condition.DUSK: "res://audio/music_dusk.ogg",
	GameManager.Condition.NIGHT: "res://audio/music_night.ogg",
	GameManager.Condition.SNOW: "res://audio/music_snow.ogg",
}

const SFX_FILES := {
	"crash": "res://audio/sfx_crash.ogg",
	"pass": "res://audio/sfx_pass.ogg",
}

var _music: AudioStreamPlayer
var _sfx: AudioStreamPlayer
var _engine: AudioStreamPlayer

func _ready() -> void:
	_music = AudioStreamPlayer.new()
	_music.bus = "Music"
	add_child(_music)

	_sfx = AudioStreamPlayer.new()
	_sfx.bus = "SFX"
	add_child(_sfx)

	_engine = AudioStreamPlayer.new()
	_engine.bus = "SFX"
	add_child(_engine)

	var engine_stream := load("res://audio/sfx_engine.ogg") if ResourceLoader.exists("res://audio/sfx_engine.ogg") else null
	if engine_stream:
		_engine.stream = engine_stream

	GameManager.condition_changed.connect(_on_condition_changed)

func play_music(condition: GameManager.Condition) -> void:
	var path: String = MUSIC_TRACKS[condition]
	if not ResourceLoader.exists(path):
		return
	_music.stream = load(path)
	_music.play()

func play_sfx(name: String) -> void:
	var path: String = SFX_FILES.get(name, "")
	if path.is_empty() or not ResourceLoader.exists(path):
		return
	_sfx.stream = load(path)
	_sfx.play()

func set_engine_speed(speed: float, min_speed: float, max_speed: float) -> void:
	if not _engine.playing:
		_engine.play()
	_engine.pitch_scale = remap(speed, min_speed, max_speed, 0.8, 2.0)

func _on_condition_changed(condition: GameManager.Condition) -> void:
	play_music(condition)
