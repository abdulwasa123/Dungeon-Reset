extends CharacterBody2D

@export var player_projectile_scene: PackedScene = preload("res://scenes/player_projectile.tscn")

@onready var gun_mouth = $GunMouth

var speed = 200

func get_input():
	# GET MOUSE TO LOOK AT CURSOR 
	look_at(get_global_mouse_position())
	# GET W-A-S-D KEYBOARD INPUT
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * speed

func _process(delta):
	get_input()
	move_and_slide()

func shoot():
	player_projectile_scene.instantiate()
