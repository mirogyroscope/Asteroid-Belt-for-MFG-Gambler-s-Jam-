extends Control

var time = 0
var score = 0
var alive = true
var crank_level = 1
var speed = 10
var just_finished = false
var is_finished = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PB.text = "PB: " + str(int(SaveData.high_score)) + "km"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if alive and (not is_finished):
		time += delta
		if time >= 7.5:
			speed += 10
			crank_level += 1
			if crank_level == 12:
				is_finished = true
				if not just_finished:
					just_finished = true
					finished()
				#get_tree().change_scene_to_file("res://finish.tscn")

			#if is_inside_tree() and not $LevelUpSFX.playing:
			if crank_level < 12:
				$LevelUpSFX.play()
			time = 0
			$Crank/ColorRect.rotation += 0.53
		score += delta * speed
		$Score.text = "Distance: " + str(int(score)) + "km"
		
func show_game_over():
	alive = false
	if score > SaveData.high_score: # improve the pb, show the pb screen
		SaveData.high_score = score # increase highscore/pb
		SaveData.save_game()
		$PB.text = "PB: " + str(int(SaveData.high_score)) + "km"
		$PBScreen.visible = true
		$PBScreen/Score.text = "Distance: " + str(int(score)) + "km"
	else: # if not a pb, shown the normal deathscreen
		$DeathScreen.visible = true
		$DeathScreen/Score.text = "Distance: " + str(int(score)) + "km"
		$DeathScreen/PB.text = "PB: " + str(int(SaveData.high_score)) + "km"

func finished():
	$FinishScreen.visible = true
	SaveData.high_score = score # increase highscore/pb
	SaveData.save_game()
	$FinishSFX.play()
	# play audio
