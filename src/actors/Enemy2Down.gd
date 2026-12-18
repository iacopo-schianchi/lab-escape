extends KinematicBody2D


export var enemy_score: int
var health = 5


func _on_Enemy2_area_entered(area: Area2D) -> void:
	if area.name == "LaserEnd":
		damage(Common.laser_damage)
	elif area.name == "Sword":
		damage(Common.sword_damage)


func damage(value: int) -> void:
	Common.emit_signal("enemy_hit")
	health -= value
	$HealthBar.value = health
	if health <= 0:
		die()


func die() -> void:
	Common.player_score += enemy_score
	Common.emit_signal("score_updated")
	Common.targeted = false
	queue_free()
