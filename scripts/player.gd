extends CharacterBody2D

@export var player_projectile_scene: PackedScene

@onready var gun_mouth = $GunMouth

var speed = 200

var is_hurt = false

func _ready():
	print("Enemy Health: " + str(Global.EnemyHealth))
	
func get_input():
	# GET MOUSE TO LOOK AT CURSOR 
	look_at(get_global_mouse_position())
	
	# Only allow moving and changing animations if we are NOT hurt
	if not is_hurt:
		# GET W-A-S-D KEYBOARD INPUT
		var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		velocity = input_direction * speed
		
		var left_click = Input.is_action_just_pressed("left_click")
		if left_click:
			shoot()

func _process(delta):
	get_input()
	move_and_slide()

func shoot():
	if player_projectile_scene == null:
		return
		
	var player_bullet = player_projectile_scene.instantiate()
	player_bullet.global_position = gun_mouth.global_position
	
	# Calculate the direction from the players center to the mouse cursor
	player_bullet.direction = (get_global_mouse_position() - global_position).normalized()
	
	get_parent().add_child(player_bullet)

func deduct_player_health(player_damage_amount):
	Global.PlayerLives -= player_damage_amount
	print("Player Health: " + str(Global.PlayerLives))
	if Global.PlayerLives <= 0:
		#$BloodAnimation.visible = true
		#$BloodAnimation.play("default")
		#await $BloodAnimation.animation_finished
		
		get_tree().get_first_node_in_group("gameover_scrn").visible = true
		get_tree().paused = true
		
		# when dead default the lives to zero so it wont count negative 
		# if enemy continues shooting when death animaton is playing
		#Global.PlayerLives = 0
		#
	#else:
		#start_hurt_sequence()
#
#func start_hurt_sequence():
	#is_hurt = true
	#velocity.x = 0 # Stop the player from sliding while hurt
	#$PlayerAnimation.play("Hit") # Play the Hit Animation
	#
	## Wait for the animation to finish playing
	#await $PlayerAnimation.animation_finished
	#
	## Now that it's done, let the player move again
	#is_hurt = false
