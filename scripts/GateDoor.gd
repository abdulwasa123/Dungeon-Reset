extends StaticBody2D

func open_door():
	# This completely deletes the StaticBody2D and the ColorRect child, 
	# unblocking the path to your Level Transition Area2D!
	queue_free()
