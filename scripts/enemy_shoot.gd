extends CharacterBody2D

var player_ref = null
var current_health = 0
const speed = 100
var is_dead = false
var can_shoot = true

@onready var shoot_timer = $Timer
@onready var gun_marker = $GunMarker
@onready var enemy_damage_cooldown = $EnemyDamageCooldown

@export var enemy_projectile_scene: PackedScene

func _ready():
	# Set this specific enemy's health to what you set in global.gd
	current_health = Global.EnemyHealth
	
func _physics_process(delta):
	if player_ref != null:
		follow_player()
		
		# Shoot if the cooldown is finished
		if can_shoot:
			shoot()
	else:
		velocity = Vector2.ZERO

	move_and_slide()

func follow_player():
	var distance_to_player = global_position.distance_to(player_ref.global_position)
	
	# If the enemy is further than 50 pixels away, keep walking toward player
	if distance_to_player > 50:
		var direction_to_player = (player_ref.global_position - global_position).normalized()
		velocity = direction_to_player * speed
		
		# IMPORTANT: If the player runs away, stop the damage timer!
		#enemy_damage_cooldown.stop()
		
	else:
		# If they are closer than 50 pixels, stop walking!
		velocity = Vector2.ZERO
		
		## Check if the timer is stopped. If it is, that means we are ready to attack!
		#if enemy_damage_cooldown.is_stopped():
			##attack_player() # Hit them immediately when in range
			#enemy_damage_cooldown.start() # Start the cooldown until the next hit

func shoot():
	print("Attempting to shoot...")
	
	if enemy_projectile_scene == null:
		print("ERROR: projectile_scene is missing!")
		return
		
	if player_ref == null:
		print("ERROR: player_ref is null! Enemy can't see the player.")
		return
		
	can_shoot = false 
	shoot_timer.start(2)
		
	var bullet = enemy_projectile_scene.instantiate()
	print("SUCCESS: Bullet instantiated!")
	
	bullet.global_position = gun_marker.global_position
	var aim = (player_ref.global_position - gun_marker.global_position).normalized()
	bullet.direction = aim
		
	get_parent().add_child(bullet)

#func attack_player():
	#var player = get_parent().get_node_or_null("Player")
	#if player and player.has_method("deduct_player_health"):
		#player.deduct_player_health(1)

func deduct_enemy_health(damage_amount):
	if is_dead:
		return
		
	# AGGRO MECHANIC: If shot from far away, find the player and attack!
	if player_ref == null:
		# Looks for a node named "Player" in the same scene
		var found_player = get_parent().get_node_or_null("Player")
		if found_player:
			player_ref = found_player
			
	# Take damage from this enemy's personal health pool
	current_health -= damage_amount
	print("Enemy Health: " + str(current_health))
	
	if current_health <= 0:
		is_dead = true
		# Stop enemy from moving or absorbing more bullets while dying
		set_physics_process(false)
		$DetectArea/CollisionShape2D.set_deferred("disabled", true)
		
		var upgrade = get_tree().get_first_node_in_group("damage_upgrade")
		if upgrade:
			upgrade.global_position = global_position
			upgrade.visible = true
			
		updatePlayerKillCount()
		
		# --- GATE UNLOCK LOGIC START ---
		# 1. Remove this specific enemy from the group immediately!
		# If we don't do this, Godot will still count this dying enemy 
		# because queue_free() doesn't delete it until the end of the frame.
		remove_from_group("Enemy")
		
		# 2. Count how many enemies are left in the whole scene
		var enemies_left = get_tree().get_nodes_in_group("Enemy").size()
		print("Enemies left in room: ", enemies_left)
		
		# 3. If the count hits exactly 0, tell the door to open!
		if enemies_left == 0:
			get_tree().call_group("Door", "open_door")
		# --- GATE UNLOCK LOGIC END ---
		
		queue_free() # Delete THIS enemy only

func updatePlayerKillCount():
	Global.KillCount += 1
	print("Kill Count: " + str(Global.KillCount))
	
func _on_detect_area_body_entered(body):
	print("Something entered the area: ", body.name) # Tells us what crossed the boundary
	if body.name == "Player":
		print("SUCCESS: Player detected by enemy!")
		player_ref = body

func _on_detect_area_body_exited(body):
	if body == player_ref:
		player_ref = null

#func _on_enemy_damage_cooldown_timeout():
	# When the cooldown finishes, if the enemy is STILL standing next to the player,
	# the 'follow_player' logic above will trigger another attack.
	# So we just need to attack again here.
	#attack_player()

func _on_timer_timeout():
	can_shoot = true
