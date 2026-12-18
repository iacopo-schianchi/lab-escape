extends Button



func _on_ResumeButton_button_up() -> void:
	get_tree().paused = false
	Common.is_paused = false


func _on_ResumeButton_button_down():
	$UIClickSound.play()
