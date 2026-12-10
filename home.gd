extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if InputMap.get_actions().any(Input.is_action_pressed):
		get_tree().change_scene_to_file("res://main.tscn")
