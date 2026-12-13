extends Area3D

var asteroid_speed = 100
var camera_z = 70
var x_limit = 30
var y_upper_limit = 10
var y_lower_limit = -14
var respawn_z = -650
var spin_speed_x = 0.0
var spin_speed_y = 0.0
var spin_speed_z = 0.0
var time = 0
var size = 0
var crank_level = 1
var dont_move = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn()
	position.z = randf_range(respawn_z, 2 * respawn_z) # first time around put it further away, slightly randomly to make sure there will be a constant stream of asteroids
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not dont_move:
		if position.z > camera_z - 10 or ((abs(position.x) < 5 or abs(position.y) < 5) and position.z > camera_z - 25): # a crude way of removing asteroids that block your sight. do opacity chaneg later!
			spawn()
		move(delta)
		spin(delta)
		time += delta
		if time >= 7.5:
			asteroid_speed += 100
			crank_level += 1
			time = 0
	else:
		$AsteroidModel.visible = false
	
func move(delta: float):
	position.z += asteroid_speed * delta

func spin(delta: float):
	rotate_x(spin_speed_x * delta)
	rotate_y(spin_speed_y * delta)
	rotate_z(spin_speed_z * delta)

func spawn():
	position.x = randf_range(-x_limit, x_limit)
	position.y = randf_range(y_lower_limit, y_upper_limit)
	position.z = respawn_z
	spin_speed_x = randf_range(-2, 2)
	spin_speed_y = randf_range(-2, 2)
	spin_speed_z = randf_range(-2, 2)
	size = randf_range(0.5, 1.5)
	scale = Vector3(size, size, size)
	if crank_level >= 11:
		dont_move = true
	
