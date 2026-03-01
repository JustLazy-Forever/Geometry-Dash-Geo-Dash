extends Area2D
@onready var happy_wheels_victory: AudioStreamPlayer2D = $"Happy Wheels Victory"


func _on_body_entered(body):
	if body.name == "Player":
		
		# Stop the game
		#get_tree().paused = true
		happy_wheels_victory.play()
		# Show UI label
		get_tree().current_scene.get_node("UI/LevelFinishedLabel").visible = true
