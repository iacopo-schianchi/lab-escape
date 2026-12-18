extends Button

export (String, FILE) var next_scene_path = ""

func _on_UpgradeStoreButton_button_up() -> void:
	var _next_scene = get_tree().change_scene(next_scene_path)


func _on_UpgradeStoreButton_button_down():
	$UIClickSound.play()
