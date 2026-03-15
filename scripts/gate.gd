extends Sprite2D

@onready var gate_door = $GateDoor

func _process(delta):
	if Global.EnemyHealth <= 0:
		gate_door.visible = false
		print("Gate Unlocked!")
		
func _on_area_2d_body_entered(body):
	get_tree().change_scene_to_file("res://scenes/room_2.tscn")
