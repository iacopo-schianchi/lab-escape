extends KinematicBody2D

onready var animationPlayer = $AnimationPlayer
onready var arrow = $Arrow

var velocity = Vector2()


func _physics_process(_delta: float) -> void:
	arrow.look_at(Common.end_position)
	velocity = Common.companion_target_position - self.global_position
	velocity *= 1.5
	if Common.companion_target_position.x < self.global_position.x:
		animationPlayer.play("Left")
	else:
		animationPlayer.play("Right")
	velocity = move_and_slide(velocity)
