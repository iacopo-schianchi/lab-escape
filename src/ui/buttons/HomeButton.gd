extends Button


export(String, FILE) var next_scene_path: = ""


func _on_HomeButton_button_up() -> void:
	var _next_scene = get_tree().change_scene(next_scene_path)
	get_tree().paused = false
	Common.is_paused = false


func _on_HomeButton_button_down():
	$UIClickSound.play()
