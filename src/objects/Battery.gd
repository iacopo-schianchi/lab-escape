extends Area2D


var health_increase = 10


func _on_Battery_area_entered(area: Area2D) -> void:
	if area.name == "EnemyDetector":
		collected()


func collected() -> void:
	if Common.player_health + health_increase <= 25:
		Common.player_health += health_increase
		$AnimationPlayer.play("Fading")
	else:
		Common.player_health = 25
		$AnimationPlayer.play("Fading")
