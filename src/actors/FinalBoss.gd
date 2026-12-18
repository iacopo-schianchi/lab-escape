extends KinematicBody2D

onready var arms = [$Arm1, $Arm2, $Arm3, $Arm4]

onready var armCollisions = [$Arm1Collision, $Arm2Collision, $Arm3Collision, $Arm4Collision]

onready var armLimbCollisions = [$Arm1LimbCollision, $Arm2LimbCollision, $Arm3LimbCollision, $Arm4LimbCollision]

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

var arm_healths = [100, 100, 100, 100]

var arms_destroyed = [false, false, false, false]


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
	var total_health = 0
	for arm in arm_healths:
		total_health += arm
	Common.boss_health = total_health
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
	var idx = arm - 1
	arm_healths[idx] -= amount
	
	if arm_healths[idx] <= 0 and not arms_destroyed[idx]:
		arms_destroyed[idx] = true
		remaining_arms -= 1
		armLimbCollisions[idx].queue_free()
		armCollisions[idx].queue_free()
		arms[idx].queue_free()
	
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
			damage(Common.laser_damage, 1)
		elif area.name == "Sword":
			damage(Common.sword_damage, 1)


func _on_Arm2Area_area_entered(area):
	if not is_moving:
		if area.name == "LaserEnd":
			damage(Common.laser_damage, 2)
		elif area.name == "Sword":
			damage(Common.sword_damage, 2)


func _on_Arm3Area_area_entered(area):
	if not is_moving:
		if area.name == "LaserEnd":
			damage(Common.laser_damage, 3)
		elif area.name == "Sword":
			damage(Common.sword_damage, 3)


func _on_Arm4Area_area_entered(area):
	if not is_moving:
		if area.name == "LaserEnd":
			damage(Common.laser_damage, 4)
		elif area.name == "Sword":
			damage(Common.sword_damage, 4)
