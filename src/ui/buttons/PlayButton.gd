extends Button

#export (String, FILE) var next_scene_path = ""


func _on_PlayButton_button_up() -> void:
	var _next_scene = get_tree().change_scene(Common.current_level)
	Common.level_number = 0


func _on_PlayButton_button_down():
	$UIClickSound.play()
