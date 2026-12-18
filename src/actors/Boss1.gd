extends StaticBody2D


var enemy_score = 1000
var can_add_enemy = true

func _ready() -> void:
	Common.boss_health = 100
	var _player_died_signal = Common.connect("player_died", self, "reset_values")



func _process(_delta: float) -> void:
	$Close.look_at(Common.player_position)
	$Open.look_at(Common.player_position)
	$OpenShell.look_at(Common.player_position)
	if Common.boss_health <=  50 and can_add_enemy:
		add_enemy()


func add_enemy() -> void:
	var instance_object: = load("res://src/actors/Boss1Minion1.tscn")
	var new_minion = instance_object.instance()
	add_child(new_minion)
	can_add_enemy = false
	var timer = Timer.new()
	timer.set_wait_time(13)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	timer.queue_free()
	can_add_enemy = true
	


func _on_OpenDamageAreaBoss1_area_entered(area: Area2D) -> void:
	if area.name == "LaserEnd":
		damage(Common.laser_damage)
	elif area.name == "EnemyDetector":
		Common.emit_signal("enemy_hit")
		damage(15)
	elif area.name == "Sword":
		Common.emit_signal("enemy_hit")
		damage(Common.sword_damage)


func reset_values() -> void:
	Common.boss_health = 100


func damage(value) -> void:
	Common.boss_health -= value
	if Common.boss_health <= 0:
		die()


func die() -> void:
	$AnimationPlayer.play("Destroyed")
	Common.emit_signal("can_open_door")
	Common.emit_signal("boss_died")
	Common.player_score += enemy_score
	Common.emit_signal("score_updated")
	Common.targeted = false
