extends Area3D

# sorry, i reused a lot of the code from the asteroiuds, so thats why there are artifacts left here

var asteroid_speed = 100
var camera_z = 70
var x_limit = 30
var y_upper_limit = 10
var y_lower_limit = -14
var respawn_z = -1300#-650
var time = 0
var player_already_has_shield = false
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
		if not player_already_has_shield:
			move(delta)
		time += delta
		if time >= 7.5:
			asteroid_speed += 100
			time = 0
			crank_level += 1
	else:
		$ShieldMesh.visible = false
	
func move(delta: float):
	position.z += asteroid_speed * delta


func spawn():
	position.x = randf_range(-x_limit, x_limit)
	position.y = randf_range(y_lower_limit, y_upper_limit)
	position.z = respawn_z
	if crank_level >= 11:
		dont_move = true
	


func _on_player_hasshield() -> void:
	position.z = respawn_z
	$ShieldMesh.visible = false
	player_already_has_shield = true


func _on_player_lostshield() -> void:
	$ShieldMesh.visible = true
	player_already_has_shield = false
