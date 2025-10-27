extends Area2D

# Crystal collectible (totally legal research material)

func _ready():
	# Connect the body_entered signal
	body_entered.connect(_on_body_entered)
	
	# Add a bobbing animation
	var tween = create_tween().set_loops()
	tween.tween_property(self, "position:y", position.y - 10, 1.0).set_trans(Tween.TRANS_SINE)
	tween.tween_property(self, "position:y", position.y, 1.0).set_trans(Tween.TRANS_SINE)

func _on_body_entered(body):
	if body.name == "Player":
		# Play a sound effect here if you have one
		print("Crystal collected! Science!")
		queue_free()  # Remove the crystal

