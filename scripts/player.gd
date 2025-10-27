extends CharacterBody2D

# Player movement constants
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const CLIMB_SPEED = 200.0

# Get the gravity from the project settings
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

# Ladder state
var on_ladder = false

func _physics_process(delta):
	# Ladder climbing logic
	if on_ladder:
		# Disable gravity on ladder
		velocity.y = 0
		
		# Vertical movement on ladder
		if Input.is_action_pressed("jump"):
			velocity.y = -CLIMB_SPEED
		elif Input.is_action_pressed("ui_down"):
			velocity.y = CLIMB_SPEED
		
		# Can still jump off ladder
		if Input.is_action_just_pressed("jump"):
			velocity.y = JUMP_VELOCITY
			on_ladder = false
	else:
		# Normal gravity when not on ladder
		if not is_on_floor():
			velocity.y += gravity * delta
		
		# Handle jump
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
	
	# Get horizontal input direction: -1, 0, 1
	var direction = Input.get_axis("move_left", "move_right")
	
	# Apply horizontal movement
	if direction:
		velocity.x = direction * SPEED
	else:
		# Apply friction when no input
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	# Move the character
	move_and_slide()

func set_on_ladder(value: bool):
	on_ladder = value

