extends State

@onready var body:= $"../.."
@onready var sprite := $"../../AnimatedSprite2D"
@onready var statem := $".."

@onready var raycaster := $"../../vision_raycast"
@onready var chaseTime := $Timer
@onready var vision := $"../../vision"
const SPEED = 120.0


func enter()->void:

	sprite.play("attack")
	await sprite.animation_finished
	statem.change_state("idle")

func physics_update(_delta:float)->void:
	var player_direction :Vector2 = (body.lastPlayerPosition - body.global_position).normalized()
	body.velocity = player_direction * SPEED
	if player_direction.x < 0:
		vision.scale.x = -1
		sprite.flip_h = true
	else:
		vision.scale.x = 1
		sprite.flip_h = false
	body.move_and_slide()
