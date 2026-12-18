extends KinematicBody2D

onready var companion_position = $CompanionTargetPosition
onready var loaded_texture = preload("res://src/assets/Robot Animation.png")
onready var unloaded_texture = preload("res://src/assets/Not Loaded Robot Animation.png")
onready var playerSprite = $PlayerSprite
onready var playerAnimationPlayer = $PlayerAnimationPlayer
onready var cameraAnimationPlayer = $CameraAnimationPlayer
onready var invisibilityMeter = $InvisibilityMeter

var speed = 250
var jump = 400
var gravity = 11
var dash = 140
var motion =  Vector2()
var jump_count = 0
var can_damage = true
var dash_position = Vector2()
var can_dash_right = true
var can_dash_left = true
var elevator_entered = false
var elevator_speed = 300
var liquid_entered = false
var liquid_speed = 30
var can_become_invisible = true
var target_cursor = preload("res://src/assets/TargetMouseCursor - 3.png")
var boss1_eye_entered = false
var can_move = true
var can_swing = true
var overlapping_bodies_left = []
var overlapping_bodies_right = []
var overlapping_areas_left = []
var overlapping_areas_right = []
var dash_right_cooling_down = false
var dash_left_cooling_down = false


func _ready() -> void:
	var _pause_sounds_signal = Common.connect("pause_sounds", self, "pause_all_sounds")
	Common.reset_values()
	var _enemy_hit_signal = Common.connect("enemy_hit", self, "enemy_hit_effect")
	var _approaching_boss_signal = Common.connect("approaching_boss", self, "prepare_boss")


func prepare_boss():
	$GameMusicPlayer.stream_paused = true
	$BossMusicPlayer.play()


func check_overlapping_bodies(direction):
	var out = true
	if direction == "left":
		for body in overlapping_bodies_left:
			if body.name == "SolidTileMap" or body.name == "SignalDoor":
				out = false
		can_dash_left = out
	elif direction == "right":
		for body in overlapping_bodies_right:
			if body.name == "SolidTileMap" or body.name == "SignalDoor":
				out = false
		can_dash_right = out


func set_states():
	
	if motion.x > 0:
		playerAnimationPlayer.play("Move Right")
	elif motion.x < 0:
		playerAnimationPlayer.play("Move Left")
	else:
		playerAnimationPlayer.play("Idle Front")


func _process(_delta: float) -> void:
	overlapping_bodies_left = $LeftDashDetector.get_overlapping_bodies()
	overlapping_bodies_right = $RightDashDetector.get_overlapping_bodies()
	check_overlapping_bodies("left")
	check_overlapping_bodies("right")
	set_states()
	Common.companion_target_position = companion_position.global_position
	Input.set_custom_mouse_cursor(target_cursor, Input.CURSOR_ARROW, Vector2(50, 50))
	$HealthBar.value = Common.player_health
	Common.player_position = self.global_position
	
	if Common.invisibility_unlocked:
		invisibilityMeter.visible = true
	if self.global_position.y - 70 > $Camera2D.limit_bottom:
		die()
	
	if Common.player_damage:
		damage(Common.damage_amount)
		Common.player_damage = false
	
	if Common.targeted:
		$Targeted.visible = true
	else:
		$Targeted.visible = false
	
	if Common.can_shoot:
		playerSprite.texture = loaded_texture
	else:
		playerSprite.texture = unloaded_texture
	


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("left_click"):
		$Sword.look_at(get_global_mouse_position())
		$SwordSoundEffect.stream_paused = false
		$SwordSoundEffect.play()
		pause_sound()
		$Sword/AnimationPlayer.play("Swing")


func pause_all_sounds() -> void:
	$SwordSoundEffect.stream_paused = true
	$LaserBeam/LaserSoundEffect.stream_paused = true


func pause_sound() -> void:
	var timer = Timer.new()
	timer.set_wait_time(0.6)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	timer.queue_free()
	$SwordSoundEffect.stream_paused = true



func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("left") and can_move:
		motion.x = -speed
	elif Input.is_action_pressed("right") and can_move:
		motion.x = speed
	else:
		motion.x = 0
	
	if Input.is_action_just_pressed("jump") and jump_count < 2 and can_move:
		motion.y = -jump
		jump_count += 1
	if Input.is_action_just_pressed("dash") and motion.x < 0 and can_dash_left and can_move and not dash_left_cooling_down:
		dash_left()
	elif Input.is_action_just_pressed("dash") and motion.x >= 0 and can_dash_right and can_move and not dash_right_cooling_down:
		dash_right()
	if elevator_entered:
		motion.y = -elevator_speed
	if liquid_entered:
		motion.y = liquid_speed
		motion.x = 0
		in_liquid()
	if Input.is_action_pressed("invisible") and Common.invisibility_unlocked and can_become_invisible:
		invisibility()
	if Input.is_action_just_released("jump") and motion.y < 0:
		motion.y *= 0.5
	if boss1_eye_entered:
		motion *= -2 
		boss1_eye_entered = false
		var timer = Timer.new()
		timer.set_wait_time(0.3)
		timer.set_one_shot(true)
		self.add_child(timer)
		timer.start()
		yield(timer, "timeout")
		can_move = true
	motion = move_and_slide(motion, Vector2.UP)
	apply_gravity()


func invisibility() -> void:
	$InvisibilityAnimationPlayer.play("Invisibility")
	invisibilityMeter.visible = false
	Common.player_is_invisible = true
	can_become_invisible = false
	var timer = Timer.new()
	timer.set_wait_time(Common.invisibility_time)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	Common.player_is_invisible = false
	timer = Timer.new()
	timer.set_wait_time(20)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	timer.queue_free()
	can_become_invisible = true
	invisibilityMeter.visible = true


func dash_right() -> void:
	$TeleportationParticles.global_position = self.global_position
	$TeleportationParticles.global_position.x -= dash
	$TeleportationParticles.emitting =  true
	dash_position.x = self.global_position.x + dash
	dash_position.y = self.global_position.y
	$TeleportationSoundEffect.play()
	set_global_position(dash_position)
	dash_right_cooling_down = true
	var timer = Timer.new()
	timer.set_wait_time(1)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	timer.queue_free()
	dash_right_cooling_down = false


func in_liquid():
	var timer = Timer.new()
	timer.set_wait_time(1)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	timer.queue_free()
	die()


func dash_left() -> void:
	$TeleportationParticles.global_position = self.global_position
	$TeleportationParticles.global_position.x += dash
	$TeleportationParticles.emitting =  true
	dash_position.x = self.global_position.x - dash
	dash_position.y = self.global_position.y
	set_global_position(dash_position)
	$TeleportationSoundEffect.play()
	dash_left_cooling_down = true
	var timer = Timer.new()
	timer.set_wait_time(1)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	timer.queue_free()
	dash_left_cooling_down = false


func enemy_hit_effect():
	$EnemyHitSoundEffect.play()
	cameraAnimationPlayer.play("ScreenShake")


func apply_gravity() -> void:
	motion.y += gravity
	if is_on_floor():
		jump_count = 0


func _on_EnemyDetector_area_entered(area: Area2D) -> void:
	can_damage = true
	if area.name == "Enemy1area" and can_damage:
		damage(5)
		can_damage = false
	elif area.name == "Enemy1LaserEnd" and can_damage:
		damage(5)
		can_damage = false
	elif area.name == "Enemy2LaserEnd" and can_damage:
		damage(5)
		can_damage = false
	elif area.name == "Enemy2" and can_damage:
		damage(5)
		can_damage = false
	elif area.name == "Enemy3" and can_damage:
		damage(10)
		can_damage = false
	elif area.name == "Enemy3LaserEnd" and can_damage:
		damage(10)
		can_damage = false
	elif area.name == "Elevator":
		elevator_entered = true
	elif area.name == "Boss1MinionArea":
		damage(5)
	elif area.name == "Minion1LaserEnd":
		damage(5)
	elif area.name == "GreenLiquid":
		liquid_entered = true
	elif area.name == "OpenDamageAreaBoss1":
		boss1_eye_entered = true
	elif area.name == "ClosedDamageShellBoss1":
		damage(12)
	elif area.is_in_group("final_boss_area"):
		boss1_eye_entered = true
		damage(12)
	elif area.name == "FinalBossLaserEnd":
		damage(6)


func _on_EnemyDetector_area_exited(area: Area2D) -> void:
	if area.name == "Elevator":
		elevator_entered = false


func damage(amount) -> void:
	$EnemyHitSoundEffect.play()
	cameraAnimationPlayer.play("ScreenShake")
	Common.player_health -= amount
	if Common.player_health <= 0:
		die()


func die() -> void:
	Common.player_died = true
	


func _on_StuckDetector_body_entered(body):
	if body.name == "SolidTileMap":
		die()
