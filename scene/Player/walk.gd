extends State

@onready var body := $"../.."
@onready var sprite := $"../../sprite"
@onready var statem := $".."
func enter()->void:
	if body.direction != Vector2.ZERO:
		body.facing = body.get_4dir(body.direction)
	#match body.facing:
		#Vector2.DOWN:
			#sprite.flip_h = false
			#sprite.play("down_walk")
		#Vector2.UP:
			#sprite.flip_h = false
			#sprite.play("up_walk")
		#Vector2.LEFT:
			#sprite.flip_h = true
			#sprite.play("side_walk")
		#Vector2.RIGHT:
			#sprite.flip_h = false
			#sprite.play("side_walk")

func update(_delta:float)->void:
	match body.facing:
		Vector2.DOWN:
			sprite.flip_h = false
			sprite.play("down_walk")
		Vector2.UP:
			sprite.flip_h = false
			sprite.play("up_walk")
		Vector2.LEFT:
			sprite.flip_h = true
			sprite.play("side_walk")
		Vector2.RIGHT:
			sprite.flip_h = false
			sprite.play("side_walk")
		
	if body.direction != Vector2.ZERO:
		body.facing = body.get_4dir(body.direction)
	body.velocity = body.direction * body.SPEED
	#GlobalLogger.info(body.facing)
	body.move_and_slide()
	if Input.is_action_just_pressed("roll"):
		statem.change_state("roll")
	if Input.is_action_just_pressed("attack") and !body.isattacking:
		statem.change_state("att1")
	if body.velocity == Vector2.ZERO:
		statem.change_state("idle")

		
