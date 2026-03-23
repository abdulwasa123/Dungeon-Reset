extends Area2D

var speed = 600
var direction = Vector2.ZERO

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position += direction * speed * delta 

func _on_body_entered(body):
	if body.has_method("deduct_enemy_health"):
		body.deduct_enemy_health(Global.player_damage)
		queue_free()
	
	# If we hit a Wall (we hit something that is not the enemy)
	elif body.name != "EnemyRoom1":
		queue_free() # Delete the bullet
