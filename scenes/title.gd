extends Control

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		GameManager.start_game()
