extends CanvasLayer

@onready var player_lives = $PlayerLives
@onready var kills = $Kills

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	player_lives.text = ("PLAYER: " + str(Global.PlayerLives))
	kills.text = ("KILLS: " + str(Global.KillCount))
