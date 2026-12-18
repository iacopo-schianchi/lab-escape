extends Node2D

var points = 10
var can_be_picked = true

func _on_EnergyCoinArea_area_entered(area: Area2D) -> void:
	if area.name == "EnemyDetector" and can_be_picked:
		picked()


func picked() -> void:
	$AudioStreamPlayer.play()
	can_be_picked = false
	$AnimationPlayer.play("Fading")
	Common.player_score += points
	Common.emit_signal("score_updated")


func _on_VisibilityNotifier2D_screen_exited():
	self.visible = false


func _on_VisibilityNotifier2D_screen_entered():
	self.visible = true
