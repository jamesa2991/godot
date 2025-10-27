extends Area2D

# Ladder that player can climb

var player_on_ladder = false
var player_ref = null

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.name == "Player":
		player_on_ladder = true
		player_ref = body
		# Tell player they're on a ladder
		if body.has_method("set_on_ladder"):
			body.set_on_ladder(true)

func _on_body_exited(body):
	if body.name == "Player":
		player_on_ladder = false
		# Tell player they're off the ladder
		if body.has_method("set_on_ladder"):
			body.set_on_ladder(false)
		player_ref = null

