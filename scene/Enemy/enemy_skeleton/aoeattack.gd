extends State
@onready var body:= $"../.."
@onready var sprite := $"../../AnimatedSprite2D"
@onready var statem := $".."
@onready var hitboxL := $"../../hitbox_l/CollisionShape2D"
@onready var hitboxR := $"../../hitbox_r/CollisionShape2D"
@onready var raycaster := $"../../vision_raycast"
@onready var chaseTime := $Timer
@onready var vision := $"../../vision"

@onready var enableHitBox:= false


func enter()->void:
	sprite.play("angry")
	await sprite.animation_finished
	sprite.play("areaAttack")
	enableHitBox = true
	await sprite.animation_finished
	statem.change_state("chase")
	
func update(_delta:float)->void:
	if enableHitBox :
		hitboxL.disabled = false
		hitboxR.disabled = false

func exit()->void:
	hitboxL.disabled = true
	hitboxR.disabled = true
