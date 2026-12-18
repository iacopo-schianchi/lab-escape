extends Button



func _on_RetryButton_button_up() -> void:
	Common.boss_health = 100
	get_tree().paused = false
	Common.is_paused = false
	var _reloaded_scene = get_tree().reload_current_scene()
	Common.player_health = Common.start_health
	Common.player_score = Common.start_score
	Common.reset_values()
	Common.can_shoot = true
	Common.player_died = false


func _on_RetryButton_button_down():
	$UIClickSound.play()
