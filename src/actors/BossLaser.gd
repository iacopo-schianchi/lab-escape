extends Node2D

const MAX_LENGTH = 3000

onready var beam = $Beam
onready var end = $End
onready var rayCast2D = $RayCast2D
var x_in_range = false
var y_in_range = false
var boss1_position = Vector2()
var boss1_can_shoot = false
var laser_range = 1000
var signal_emitted = false

func _ready() -> void:
	var timer = Timer.new()
	timer.set_wait_time(4)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	boss1_can_shoot = true


func _physics_process(_delta: float) -> void:
	boss1_position = self.global_position
	var local_player_position = Common.player_position - boss1_position
	
	
	if local_player_position.x < laser_range and local_player_position.x > -laser_range:
		x_in_range = true
	else:
		x_in_range = false
	if local_player_position.y > -laser_range and local_player_position.y < laser_range:
		y_in_range = true
	else:
		y_in_range = false
	
	if boss1_can_shoot and x_in_range and y_in_range and Common.player_is_invisible == false and not signal_emitted:
		Common.emit_signal("approaching_boss")
		signal_emitted = true

	if boss1_can_shoot and x_in_range and y_in_range and Common.player_is_invisible == false:
		Common.targeted = true
		var timer = Timer.new()
		timer.set_wait_time(0.23)
		timer.set_one_shot(true)
		self.add_child(timer)
		timer.start()
		yield(timer, "timeout")
		$End/Particles2D.emitting = true
		$End/Boss1LaserEnd/CollisionShape2D.disabled = false
		Common.targeted = false
		self.visible = true
		var player_position = local_player_position
		var max_cast_to = player_position.normalized() * MAX_LENGTH
		rayCast2D.cast_to = max_cast_to
		if rayCast2D.is_colliding():
			end.global_position = rayCast2D.get_collision_point()
		else:
			end.global_position = rayCast2D.cast_to
		beam.rotation = rayCast2D.cast_to.angle()
		beam.region_rect.end.x = end.position.length()
		timer.set_wait_time(1.27)
		timer.set_one_shot(true)
		timer.start()
		yield(timer, "timeout")
		$End/Particles2D.emitting = false
		boss1_can_shoot = false
		
		timer.set_wait_time(6)
		timer.set_one_shot(true)
		timer.start()
		yield(timer, "timeout")
		timer.queue_free()
		boss1_can_shoot = true
	else:
		$End/Boss1LaserEnd/CollisionShape2D.disabled = true
		self.visible = false


func _on_Boss1LaserEnd_area_entered(area: Area2D) -> void:
	if area.name == "EnemyDetector":
		Common.damage_amount = 5
		Common.player_damage = true
