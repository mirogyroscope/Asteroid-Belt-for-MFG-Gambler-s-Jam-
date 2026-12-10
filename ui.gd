extends Control

var time = 0
var score = 0
var alive = true
var crank_level = 1 # work on this later.
var speed = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PB.text = "PB: " + str(int(SaveData.high_score)) + "km"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if alive:
		time += delta
		if time >= 10.0:
			speed += 10
			crank_level += 1
			$LevelUpSFX.play()
			time = 0
		score += delta * speed
		$Score.text = "Distance: " + str(int(score)) + "km"
		$CrankLevel.text = "Crank Level: " + str(int(crank_level))
		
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
