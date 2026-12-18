extends KinematicBody2D

var speed = 100
var motion = Vector2()
var health = 20
var original_position = Vector2()


func _ready() -> void:
	original_position = self.global_position


func _physics_process(_delta: float) -> void:
	motion = Common.player_position - self.global_position
	motion = move_and_slide(motion.normalized() * speed)


func _on_Boss1MinionArea_area_entered(area: Area2D) -> void:
	if area.name == "LaserEnd":
		damage(Common.laser_damage)


func damage(value) -> void:
	health -= value
	if health <= 0:
		die()


func die() -> void:
	self.visible = false
	set_global_position(original_position)
