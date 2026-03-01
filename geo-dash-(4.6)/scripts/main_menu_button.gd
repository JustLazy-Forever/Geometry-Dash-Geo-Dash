extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta) -> void:
	if Input.is_action_pressed("quit game"):
		get_tree().quit()

func _on_pressed() -> void:
	print("Button pressed")
	get_tree().change_scene_to_file("res://scenes/Game.tscn")
