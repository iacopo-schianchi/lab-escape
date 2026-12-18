extends KinematicBody2D


export var enemy_score: int
var gravity = 11
var speed = 70
var motion = Vector2()
var health = 15



func _physics_process(_delta: float) -> void:
	if is_on_wall():
		speed *= -1
	motion.x = speed
	
	motion = move_and_slide(motion, Vector2.UP)
	motion.y += gravity


func damage(value: int) -> void:
	Common.emit_signal("enemy_hit")
	health -= value
	$HealthBar.value = health
	if health <= 0:
		die()


func _on_Enemy3_area_entered(area: Area2D) -> void:
	if area.name == "LaserEnd":
		damage(Common.laser_damage)
	elif area.name == "Sword":
		damage(Common.sword_damage)
	elif area.name == "GreenLiquid":
		die()


func die() -> void:
	Common.player_score += enemy_score
	Common.emit_signal("score_updated")
	Common.targeted = false
	queue_free()


func _on_RightDetector_body_exited(body: Node) -> void:
	if body.name == "SolidTileMap":
		speed *= -1


func _on_LeftDetector_body_exited(body: Node) -> void:
	if body.name == "SolidTileMap":
		speed *= -1
