extends KinematicBody2D

onready var animationPlayer = $AnimationPlayer

export var enemy_score: int
var health = 5


func _process(_delta: float) -> void:
	if Common.player_position.x < self.global_position.x:
		animationPlayer.play("LookLeft")
	elif Common.player_position.x >= self.global_position.x:
		animationPlayer.play("LookRight")


func _on_Enemy2_area_entered(area: Area2D) -> void:
	if area.name == "LaserEnd":
		damage(Common.laser_damage)
	elif area.name == "Sword":
		damage(Common.sword_damage)
		


func damage(value: int) -> void:
	Common.emit_signal("enemy_hit")
	health -= value
	$HealthBar.value -= value
	if health <= 0:
		die()


func die() -> void:
	Common.player_score += enemy_score
	Common.emit_signal("score_updated")
	Common.targeted = false
	queue_free()
