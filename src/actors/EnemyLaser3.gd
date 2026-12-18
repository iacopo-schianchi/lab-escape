extends Node2D

const MAX_LENGTH = 2000

onready var beam = $Beam
onready var end = $End
onready var rayCast2D = $RayCast2D
var x_in_range = false
var y_in_range = false
var enemy3_position = Vector2()
var enemy3_can_shoot = true
var laser_range = 400

func _physics_process(_delta: float) -> void:
	enemy3_position = self.global_position
	var local_player_position = Common.player_position - enemy3_position
	
	
	if local_player_position.x < laser_range and local_player_position.x > -laser_range:
		x_in_range = true
	else:
		x_in_range = false
	if local_player_position.y > -laser_range and local_player_position.y < laser_range:
		y_in_range = true
	else:
		y_in_range = false


	if enemy3_can_shoot and x_in_range and y_in_range and Common.player_is_invisible == false:
		Common.targeted = true
		var timer = Timer.new()
		timer.set_wait_time(1)
		timer.set_one_shot(true)
		self.add_child(timer)
		timer.start()
		yield(timer, "timeout")
		$End/Particles2D.emitting = true
		$End/Enemy3LaserEnd/CollisionShape2D.disabled = false
		Common.targeted = false
		var player_position = local_player_position
		var max_cast_to = player_position.normalized() * MAX_LENGTH
		rayCast2D.cast_to = max_cast_to
		if rayCast2D.is_colliding():
			end.global_position = rayCast2D.get_collision_point()
		else:
			end.global_position = rayCast2D.cast_to
		beam.rotation = rayCast2D.cast_to.angle()
		beam.region_rect.end.x = end.position.length()
		self.visible = true
		timer.set_wait_time(0.15)
		timer.set_one_shot(true)
		timer.start()
		yield(timer, "timeout")
		$End/Particles2D.emitting = false
		enemy3_can_shoot = false
		timer.set_wait_time(3.5)
		timer.set_one_shot(true)
		timer.start()
		yield(timer, "timeout")
		timer.queue_free()
		enemy3_can_shoot = true
	else:
		$End/Enemy3LaserEnd/CollisionShape2D.disabled = true
		self.visible = false


func _on_Enemy3LaserEnd_area_entered(area: Area2D) -> void:
	if area.name == "EnemyDetector":
		Common.damage_amount = 10
		Common.player_damage = true
