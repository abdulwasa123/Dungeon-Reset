extends Sprite2D

func _on_area_2d_body_entered(body):
	Global.player_damage += 1 # Upgrade the player's damage!
	print("Damage upgraded! Current damage: ", Global.player_damage)
	
	var DamageNotificationLabel = get_tree().get_first_node_in_group("DamageNotificationLabel")
	
	if DamageNotificationLabel:
		DamageNotificationLabel.visible = true
	
		# CREATES A TIMER, SET IT TO 2 SECONDS THEN ADD A TIMEOUT FUNCTION
		get_tree().create_timer(2.0).timeout.connect(func(): 
			if is_instance_valid(DamageNotificationLabel):
				DamageNotificationLabel.visible = false
		) 

	queue_free()
