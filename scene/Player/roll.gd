extends State

@onready var body := $"../.."
@onready var sprite := $"../../sprite"
@onready var statem := $".."
@onready var toRunState := false
const SPEED = 160

@onready var bufferAttack := false
func enter()->void:
	body.velocity = body.direction.normalized() * SPEED
	$"../../player_hurtbox/CollisionShape2D".disabled = true
	$iframe.connect("timeout", iframestop)
	$iframe.start()
	body.isrolling = true
	match body.facing:
		Vector2.DOWN:
			sprite.flip_h = false
			sprite.play("down_roll")
			
		Vector2.UP:
			sprite.flip_h = false
			sprite.play("up_roll")

		Vector2.LEFT:
			sprite.flip_h = true
			sprite.play("side_roll")
		
		Vector2.RIGHT:
			sprite.flip_h = false
			sprite.play("side_roll")

	await sprite.animation_finished
	if bufferAttack:
		statem.change_state("att1")
	else:
		statem.change_state("idle")
	
func update(_delta:float)->void:
	if Input.is_action_just_pressed("attack"):
		bufferAttack = true
	
	body.move_and_slide()

func exit()->void:
	bufferAttack = false

func iframestop():
	$"../../player_hurtbox/CollisionShape2D".disabled = false
		
