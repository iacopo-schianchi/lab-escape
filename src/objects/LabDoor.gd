extends StaticBody2D


func _ready() -> void:
	Common.end_position = self.global_position


func _on_OpenDetector_area_entered(area: Area2D) -> void:
	if area.name == "EnemyDetector":
		$DoorSoundPlayer.play()
		$AnimationPlayer.play("Opening")


func _on_OpenDetector_area_exited(area: Area2D) -> void:
	if area.name == "EnemyDetector":
		$AnimationPlayer.play_backwards("Opening")
