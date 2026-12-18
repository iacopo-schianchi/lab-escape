extends KinematicBody2D

export (Array) var x_range = [0, 100]
export (Array) var y_range = [0, 100]

var random_x = RandomNumberGenerator.new()
var random_y = RandomNumberGenerator.new()

# Default

func _ready():
	randomize_position()
	set_y()

# Custom

func randomize_position():
	random_x.randomize()
	random_y.randomize()
	var random_x_range = random_x.randf_range(x_range[0], x_range[1])
	var random_y_range = random_y.randf_range(y_range[0], y_range[1])
	self.global_position.x = random_x_range
	self.global_position.y = random_y_range


func set_y():
	var new_position = Vector2()
	# DOES NOT DETECT COLLISION
	if $PositionRayCast.is_colliding():
		print("Collided")
		new_position = $PositionRayCast.get_collision_point()
	print($PositionRayCast.is_colliding())

# Signals
