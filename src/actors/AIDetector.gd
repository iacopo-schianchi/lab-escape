extends Area2D

export(int, "Happy", "Sad", "Surprised", "Angry") var emotion
var emotions = ["Happy", "Sad", "Surprised", "Angry"]
export (String, MULTILINE) var message = ""



func _on_AIDetector_area_entered(area: Area2D) -> void:
	if area.name == "EnemyDetector":
		Common.ai_message = message
		Common.ai_talk = true
		Common.emotion = emotions[emotion]


func _on_AIDetector_area_exited(area: Area2D) -> void:
	if area.name == "EnemyDetector":
		queue_free()
