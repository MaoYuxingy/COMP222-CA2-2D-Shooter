extends CharacterBody2D

# Enemy movement speed
@export var speed: float = 150.0

# Reference to the player
var player: Node2D = null

func _ready() -> void:
	# Force add to group via code to bypass UI issues
	add_to_group("enemies")
	
	# Find the player node in the MainMap
	player = get_node_or_null("/root/MainMap/Player")
	
	# Fallback just in case the path is slightly different
	if player == null and get_parent().has_node("Player"):
		player = get_parent().get_node("Player")

func _physics_process(delta: float) -> void:
	# 1. Move towards the player
	if player != null:
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
		
		# Make zombie face the player
		look_at(player.global_position)
	
	move_and_slide()

	# 2. Check collisions
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		# If it hits the Player
		if collider != null and collider.name == "Player":
			# Check if player has take_damage method
			if collider.has_method("take_damage"):
				collider.take_damage(25) # Bite for 25 damage
				
				# Zombie dies after biting
				queue_free()
