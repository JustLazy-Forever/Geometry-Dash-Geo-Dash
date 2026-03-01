extends CharacterBody2D
const SPEED = 600.0  # Horizontal speed (pixels per second)
const JUMP_VELOCITY = -900.0  # Jump force
var gravity = 3600.0  # Gravity strength

const ROTATION_SPEED = 6.0  # Adjust this to control spin speed
@export var loading: Node2D

var is_dead = false

var score_ = 0

func _ready():
	rotation = 0
	# Optional: add player to a group for easy identification
	GameManager.increase_score(0)
	
func _physics_process(delta: float) -> void:
	if is_dead:
		return  # Stop processing if dead
	# Constant horizontal speed
	velocity.x = SPEED 
	
	# Add the gravity.
	# Add gravity
	if not is_on_floor():
		velocity.y += gravity * delta
		# Handle rotation while in the air
		$spr_player.rotation_degrees += 450 * delta 
	else:
		# Snap rotation to nearest 90 degrees on land
		$spr_player.rotation_degrees = round($spr_player.rotation_degrees / 90) * 90
	# Handle jump action
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	if Input.is_action_pressed("quit game"):
		get_tree().quit()
	
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		if collider is TileMapLayer:
			# Check which tile was hit using tile data
			var hit_pos = collision.get_position() - collision.get_normal() * 2.0
			var tile_pos = collider.local_to_map(collider.to_local(hit_pos))
			var tile_data = collider.get_cell_tile_data(tile_pos) # layer 0
			if tile_data:
				# Debug print to see what's happening
					print("Hit Node: ", collider.name)
					print("TileSet has 'deadly': ", collider.tile_set.get_custom_data_layers_count())
			if tile_data and tile_data.get_custom_data("deadly"):
				die()
	
func die():
	if is_dead:
		return  # Prevent multiple death calls
	
	is_dead = true
	print("Player died!")
	
	# Visual feedback - make player red and spin
	modulate = Color.RED
	# Optional: death animation
	var tween = create_tween()
	tween.tween_property(self, "rotation", rotation + PI * 2, 0.5)
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	
	# Wait a moment then restart
	await get_tree().create_timer(0.5).timeout
	
	restart_level()

func restart_level():
	# Reload the current scene
	GameManager.increase_score(1)
	get_tree().reload_current_scene()
	
