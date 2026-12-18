extends KinematicBody2D

var speed = 100
var motion = Vector2()
var health = 20
var original_position = Vector2()


func _physics_process(_delta: float) -> void:
	motion = Common.player_position - self.global_position
	if self.global_position.x > Common.player_position.x:
		$Sprite.scale.x = 1.5
	else:
		$Sprite.scale.x = -1.5
	motion = move_and_slide(motion.normalized() * speed)


func _on_Boss1MinionArea_area_entered(area: Area2D) -> void:
	if area.name == "LaserEnd":
		damage(Common.laser_damage)
	elif area.name == "Sword":
		Common.emit_signal("enemy_hit")
		damage(Common.sword_damage)


func damage(value) -> void:
	health -= value
	$HealthBar.value = health
	if health <= 0:
		die()


func die() -> void:
	queue_free()
	
 
