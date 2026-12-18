extends Node2D

const MAX_LENGTH = 2000

onready var beam = $Beam
onready var end = $End
onready var rayCast2D = $RayCast2D



func _ready() -> void:
	Common.can_shoot = true
	var _enemy_hit_signal = Common.connect("enemy_hit", self, "show_damage_amount")


func _process(_delta: float) -> void:
	if Common.can_shoot and Input.is_action_just_released("shoot") and Common.is_paused == false:
		cool_down(Common.recharge_speed)	
	if Common.player_died:
		Common.can_shoot = true
		


func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("shoot") and Common.can_shoot and Common.is_paused == false:
		$End/LaserEnd/CollisionShape2D.disabled = false
		$LaserSoundEffect.stream_paused = false
		$LaserSoundEffect.play()
		pause_sound()
		
		$End/Particles2D.emitting = true
		var mouse_position = get_local_mouse_position()
		var max_cast_to = mouse_position.normalized() * MAX_LENGTH
		rayCast2D.cast_to = max_cast_to
		if rayCast2D.is_colliding():
			end.global_position = rayCast2D.get_collision_point()
		else:
			end.global_position = rayCast2D.cast_to
		beam.rotation = rayCast2D.cast_to.angle()
		beam.region_rect.end.x = end.position.length()
		self.visible = true
		var timer = Timer.new()
		timer.set_wait_time(0.3)
		timer.set_one_shot(true)
		self.add_child(timer)
		timer.start()
		yield(timer, "timeout")
		timer.queue_free()
		if not Common.is_paused:
			cool_down(Common.recharge_speed)
	else:
		$End/LaserEnd/CollisionShape2D.disabled = true
		self.visible = false


func pause_sound() -> void:
	var timer = Timer.new()
	timer.set_wait_time(1.58)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	timer.queue_free()
	$LaserSoundEffect.stream_paused = true


func cool_down(cool_down_time):
	Common.can_shoot = false
	$End/Particles2D.emitting = false
	var timer = Timer.new()
	timer.set_wait_time(cool_down_time)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	timer.queue_free()
	Common.can_shoot = true


func show_damage_amount() -> void:
	$End/DamageLabel.text = "%s" % Common.laser_damage
	$End/LaserEndAnimation.play("DamageNumber")


func _on_LaserEnd_area_entered(area: Area2D) -> void:
	if area.name != "EnemyDetector":
		Common.emit_signal("enemy_hit")
	if area.name == "Enemy2":
		Common.enemy2_damage = true
