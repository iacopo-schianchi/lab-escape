extends KinematicBody2D

onready var arm1 = $Arm1
onready var arm2 = $Arm2
onready var arm3 = $Arm3
onready var arm4 = $Arm4

onready var arm1Collision = $Arm1Collision
onready var arm2Collision = $Arm2Collision
onready var arm3Collision = $Arm3Collision
onready var arm4Collision = $Arm4Collision 

onready var arm1LimbCollision = $Arm1LimbCollision
onready var arm2LimbCollision = $Arm2LimbCollision
onready var arm3LimbCollision = $Arm3LimbCollision
onready var arm4LimbCollision = $Arm4LimbCollision

onready var animationPlayer = $AnimationPlayer

onready var rotatingCollision = $RotatingCollision

var enemy_score = 1500
var remaining_arms = 4
var speed = 120
var motion = Vector2()
var timer = Timer.new()
var rotate_timer = Timer.new()
var state = "still"
var shooting_time = 14
var still_time = 4
var moving_time = 8
var is_moving = state == "moving"

var arm1_health = 100
var arm2_health = 100
var arm3_health = 100
var arm4_health = 100

var arm1_destroyed = false
var arm2_destroyed = false
var arm3_destroyed = false
var arm4_destroyed = false

# Default

func _ready():
	self.add_child(rotate_timer)
	Common.boss_health = 400
	Common.emit_signal("approaching_boss")
	timer.connect("timeout", self, "change_state")
	timer.set_wait_time(still_time)
	timer.set_one_shot(false)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")


func _physics_process(delta):
	if is_moving:
		motion = Common.player_position - self.global_position
		motion = motion.normalized() * speed
	else:
		motion = Vector2.ZERO
	motion = move_and_slide(motion)


func _process(delta):
	Common.boss_health = remaining_arms * 100
	Common.boss_position = self.global_position

# Custom

func change_state():
	if state == "shooting":
		# Change to moving
		rotatingCollision.disabled = false
		animationPlayer.play("Rotating")
		state = "moving"
		Common.final_boss_shooting = false
		is_moving = true
		timer.set_wait_time(moving_time)
	elif state == "still":
		# Change to shooting
		state = "shooting"
		Common.final_boss_shooting = true
		timer.set_wait_time(shooting_time)
	elif state == "moving":
		# Change to still
		rotatingCollision.disabled = true
		animationPlayer.play("RESET")
		state = "still"
		is_moving = false
		timer.set_wait_time(still_time)


func damage(amount, arm):
	Common.emit_signal("enemy_hit")
	if arm == "1":
		arm1_health -= amount
	elif arm == "2":
		arm2_health -= amount
	elif arm == "3":
		arm3_health -= amount
	elif arm == "4":
		arm4_health -= amount
	if arm1_health <= 0 and not arm1_destroyed:
		arm1_destroyed = true
		remaining_arms -= 1
		arm1LimbCollision.queue_free()
		arm1Collision.queue_free()
		arm1.queue_free()
	elif arm2_health <= 0 and not arm2_destroyed:
		arm2_destroyed = true
		remaining_arms -= 1
		arm2LimbCollision.queue_free()
		arm2Collision.queue_free()
		arm2.queue_free()
	elif arm3_health <= 0 and not arm3_destroyed:
		arm3_destroyed = true
		remaining_arms -= 1
		arm3LimbCollision.queue_free()
		arm3Collision.queue_free()
		arm3.queue_free()
	elif arm4_health <= 0 and not arm4_destroyed:
		arm4_destroyed = true
		remaining_arms -= 1
		arm4LimbCollision.queue_free()
		arm4Collision.queue_free()
		arm4.queue_free()
	if remaining_arms <= 0:
		die()


func die():
	Common.boss_health = 0
	Common.emit_signal("can_open_door")
	Common.emit_signal("boss_died")
	Common.player_score += enemy_score
	Common.emit_signal("score_updated")
	Common.targeted = false
	queue_free()

# Signals

func _on_Arm1Area_area_entered(area):
	if not is_moving:
		if area.name == "LaserEnd":
			damage(Common.laser_damage, "1")
		elif area.name == "Sword":
			damage(Common.sword_damage, "1")


func _on_Arm2Area_area_entered(area):
	if not is_moving:
		if area.name == "LaserEnd":
			damage(Common.laser_damage, "2")
		elif area.name == "Sword":
			damage(Common.sword_damage, "2")


func _on_Arm3Area_area_entered(area):
	if not is_moving:
		if area.name == "LaserEnd":
			damage(Common.laser_damage, "3")
		elif area.name == "Sword":
			damage(Common.sword_damage, "3")


func _on_Arm4Area_area_entered(area):
	if not is_moving:
		if area.name == "LaserEnd":
			damage(Common.laser_damage, "4")
		elif area.name == "Sword":
			damage(Common.sword_damage, "4")
