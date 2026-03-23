extends Area2D

var speed = 500
var direction = Vector2.ZERO

func _physics_process(delta):
	position += direction * speed * delta

func _on_body_entered(body):
	print("Bullet just collided with: ", body.name) # Tells us what it hit!
	# 1. Did we hit the player?
	if body.has_method("deduct_player_health"):
		body.deduct_player_health(1)
		queue_free()
		
		# If we hit a Wall (we hit something that is not the player)
	elif body.name != "Player":
		queue_free() # Delete the bullet
