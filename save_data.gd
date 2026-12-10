extends Node

const SAVE_PATH = "user://save.cfg" # the permanent location for the users save data

var high_score = 0.0

func _ready() -> void:
	load_game()

func load_game():
	var config = ConfigFile.new()
	var err = config.load(SAVE_PATH)
	high_score = config.get_value("game", "high_score", 0.0)

func save_game():
	var config = ConfigFile.new()
	config.set_value("game", "high_score", high_score)
	var err = config.save(SAVE_PATH)
