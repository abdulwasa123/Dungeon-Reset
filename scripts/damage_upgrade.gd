extends Label

func _on_area_2d_body_entered(body):
	print("Damage Upgrade Collected")
	Global.EnemyHealth -= 1
	print("Enemy Health: " + str(Global.EnemyHealth))
	visible = false
