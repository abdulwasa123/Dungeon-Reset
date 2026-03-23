extends Node

var PlayerLives = 6
var EnemyHealth = 3
var KillCount = 0
var BossHealth = 45
var player_damage: = 0.5

var available_rooms: Array = [
	#preload("res://scenes/main.tscn"),
	preload("res://scenes/room_2.tscn"),
	preload("res://scenes/room_3.tscn"),
	preload("res://scenes/bonus_room.tscn"),
	preload("res://scenes/boss_room.tscn")
]

# function that draws a random room
func get_next_room():
	# Check if we ran out of rooms!
	if available_rooms.is_empty():
		return null 

	# Shuffle the deck so the order is totally random
	available_rooms.shuffle()

	# pop_back() pulls the last room out of the list AND deletes it from the deck.
	# No duplicates allowed!
	return available_rooms.pop_back()
