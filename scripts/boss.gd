extends "res://scripts/enemy_shoot.gd"

func _ready():
	# Set this specific enemy's health to what you set in global.gd
	current_health = Global.BossHealth
