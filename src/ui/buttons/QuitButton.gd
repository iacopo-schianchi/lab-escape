extends Button



func _on_QuitButton_button_up() -> void:
	SaveData.saveData()
	get_tree().quit()
	


func _on_QuitButton_button_down():
	$UIClickSound.play()
