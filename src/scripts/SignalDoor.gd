extends StaticBody2D

var can_open_self = false


func _ready() -> void:
	Common.end_position = self.global_position
	var _can_open_signal = Common.connect("can_open_door", self, "can_open")


func can_open() -> void:
	can_open_self = true


func _on_OpenDetector_area_entered(area: Area2D) -> void:
	
	if area.name == "EnemyDetector" and can_open_self:
		$DoorSoundPlayer.play()
		$AnimationPlayer.play("Opening")


func _on_OpenDetector_area_exited(area: Area2D) -> void:
	if area.name == "EnemyDetector" and can_open_self:
		$AnimationPlayer.play_backwards("Opening")
