extends Sprite2D
		
func _on_area_2d_body_entered(body):
	#get_tree().change_scene_to_file("res://scenes/room_2.tscn")
	if body.name == "Player":
		
		# 1. Ask the Global script to draw a card from the deck
		var next_room_scene = Global.get_next_room()
		
		# 2. If the deck wasn't empty, warp to that room!
		if next_room_scene != null:
			get_tree().change_scene_to_packed(next_room_scene)
			
		# 3. If the deck WAS empty, the player beat the game!
		else:
			get_tree().get_first_node_in_group("win_scrn").visible = true
			# get_tree().change_scene_to_file("res://WinScreen.tscn")
