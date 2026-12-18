extends KinematicBody2D

export (String, FILE) var next_scene_path = ""
var motion = Vector2()
var speed = 400


func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("play_level"):
		var _next_scene = get_tree().change_scene(next_scene_path)
	if Input.is_action_pressed("left"):
		motion.x = -speed
	elif Input.is_action_pressed("right"):
		motion.x = speed
	else:
		motion.x = 0
	if Input.is_action_pressed("jump"):
		motion.y = -speed
	elif Input.is_action_pressed("dash"):
		motion.y = speed
	else:
		motion.y = 0
	motion = move_and_slide(motion)
