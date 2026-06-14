extends Control

func _ready() -> void:
	$LabelDays.text = "DAYS SURVIVED: %d" % GameManager.current_day
	$LabelPasses.text = "CARS PASSED: %d" % GameManager.total_passes
	$LabelHighScore.text = "BEST: %d DAYS" % GameManager.high_score

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		GameManager.start_game()
