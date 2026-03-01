extends AudioStreamPlayer2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	var camera = get_viewport().get_camera_2d() # Use get_camera_3d() for 3D
	if camera:
		global_position = camera.global_position
