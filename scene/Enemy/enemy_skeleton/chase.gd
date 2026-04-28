extends State
@onready var body:= $"../.."
@onready var sprite := $"../../AnimatedSprite2D"
@onready var statem := $".."
@onready var attackrange := $"../../attackrange"
@onready var raycaster := $"../../vision_raycast"
@onready var chaseTime := $Timer
@onready var vision := $"../../vision"
@onready var _pausebeforeatatck = false
@onready var player_direction := Vector2.ZERO

const SPEED = 30.0
func enter()->void:
	attackrange.connect("body_entered",_startattacking)
	chaseTime.connect("timeout",stopchase)
	vision.connect("body_exited",_playerNotOnArea)
	#chaseTime.start()
	sprite.play("walk")

func _startattacking(bodyp : CharacterBody2D):
	
	if bodyp.name == "MyPlayer":
		body.lastPlayerPosition = bodyp.global_position
		_pausebeforeatatck = true
		sprite.play("angry")
		await sprite.animation_finished
		statem.change_state("attack")

func _playerNotOnArea(bodyP : CharacterBody2D ):
	#print(bodyP.name," is exiting -> ",self)
	if bodyP.name == "MyPlayer":
		chaseTime.start()


func exit()->void:
	_pausebeforeatatck = false
func stopchase()->void:
	
	statem.change_state("idle")
	
func physics_update(_delta:float)->void:
	if !_pausebeforeatatck:
		player_direction = (MyPlayer.global_position - body.global_position).normalized()
	else :
		player_direction = Vector2.ZERO
	body.velocity = player_direction * SPEED
	if player_direction.x < 0:
		vision.scale.x = -1
		sprite.flip_h = true
	else:
		vision.scale.x = 1
		sprite.flip_h = false
	body.move_and_slide()
	
