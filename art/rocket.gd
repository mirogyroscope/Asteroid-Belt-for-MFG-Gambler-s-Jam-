extends Area3D

var x_limit = 30
var y_upper_limit = 10
var y_lower_limit = -14
var mov_speed = 15#25
var move_speed_increase = 3.5
var rocket_angle = 0.4
var turn_speed = 2.0
var has_shield = false
var dead = false
var time = 0
var speed = 10
var crank_level = 1
var target = Vector3(0,0,0)
var lerp_speed = 0.3

signal died
signal hasshield
signal lostshield

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(_on_area_entered)
	position = Vector3(0,0,0) # go to the default spot


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not dead:
		move(delta)
		time += delta
		if time >= 7.5:
			speed += 10
			crank_level += 1
			time = 0
	if Input.is_action_pressed("restart"):
		get_tree().call_deferred("reload_current_scene") # restart the game, need to reaplace this with something more garceful!


	
	
func move(delta: float): # needs smoothing
	# this will make the rocket move around based on inputs, but with limits.
	# need to add smoothing!
	if position.x > - x_limit:
		if Input.is_action_pressed("left"):
			target.x -= (mov_speed + move_speed_increase * crank_level) * delta# * crank_level
			rotation.y = lerp_angle(rotation.y, rocket_angle, delta * turn_speed)
	
	if position.x < x_limit:
		if Input.is_action_pressed("right"):
			target.x += (mov_speed + move_speed_increase * crank_level) * delta# * crank_level
			rotation.y = lerp_angle(rotation.y, - rocket_angle, delta * turn_speed)
	
	if position.y < y_upper_limit:
		if Input.is_action_pressed("up"):
			target.y += (mov_speed + move_speed_increase * crank_level) * delta# * crank_level
			rotation.x = lerp_angle(rotation.x, rocket_angle, delta * turn_speed)
	
	if position.y > y_lower_limit:
		if Input.is_action_pressed("down"):
			target.y -= (mov_speed + move_speed_increase * crank_level) * delta
			rotation.x = lerp_angle(rotation.x, - rocket_angle, delta * turn_speed)
		
	if not InputMap.get_actions().any(Input.is_action_pressed):
		rotation.x = lerp_angle(rotation.x, 0, delta * turn_speed)
		rotation.y = lerp_angle(rotation.y, 0, delta * turn_speed)
		
	position = lerp(position, target, lerp_speed)
	# this will make the rocket twist a bit in the direction it is moving.
	# will need to lerp or smth to make it smooth

func _on_area_entered(area):
	if area.is_in_group("asteroid"): # if you hit an asteroid
		if not dead: # prevent weird post-mortem behaviour
			if not has_shield: # if you have no shield, KO
				game_over()
			if has_shield:
				has_shield = false # regardless of whether or not you had a shield, you don't have one anymore
				$PlayerShield.visible = false # and since you don't have one, don't show one!
				$LoseShieldNoise.play()
				lostshield.emit()
		# tell that asteroid to reset itself (so it can't hit twice)
	elif area.is_in_group("shield"): # gotta do this later
		if not dead: # prevent weird post-mortem behaviour
			has_shield = true
			$PlayerShield.visible = true
			$ShieldNoise.play()
			hasshield.emit()
		# emit picked_up, passing along what kind of pickup it was
		# tell the pickup to remove/reset itself
		
func game_over():
	if not dead:
		$ExplosionNoise.play() # play an explosion noise
		$Sketchfab_Scene.visible = false # make it disappear upon collision
		$Tinker.visible = false # make flames disappear upon collision
		$Tinker2.visible = false # make flames disappear upon collision
		$Tinker3.visible = false # make flames disappear upon collision
		$Tinker4.visible = false # make flames disappear upon collision
		$PlayerShield.visible = false # prevent any shields from appearing in post-mortem collection
		dead = true
		died.emit()
		# get ui to show smth
