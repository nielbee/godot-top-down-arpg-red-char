extends State

@onready var body:= $"../.."
@onready var sprite := $"../../AnimatedSprite2D"
@onready var statem := $".."
@onready var hitboxL := $"../../hitbox_l/CollisionShape2D"
@onready var hitboxR := $"../../hitbox_r/CollisionShape2D"
@onready var raycaster := $"../../vision_raycast"
@onready var chaseTime := $Timer
@onready var vision := $"../../vision"
const SPEED = 110.0

var randNextMove := ["fallback","aoeattack"]

func exit()->void:
	hitboxL.disabled = true
	hitboxR.disabled = true
	 

func enter()->void:
	
	body.toAreaAtt= true
	$"../../hitbox_l".connect("area_entered",isHittingEnemy)
	$"../../hitbox_r".connect("area_entered",isHittingEnemy)
	$"../../attackrange".connect("area_entered",toChase)
	sprite.play("attack")
	await sprite.animation_finished
	if body.toAreaAtt :
		statem.change_state("aoeattack")
	else:
		statem.change_state("chase")

func physics_update(_delta:float)->void:
	var player_direction :Vector2 = (body.lastPlayerPosition - body.global_position).normalized()
	body.velocity = player_direction * SPEED
	if player_direction.x < 0:
		vision.scale.x = -1
		hitboxL.disabled = false
		sprite.flip_h = true
	else:
		vision.scale.x = 1
		hitboxR.disabled = false
		sprite.flip_h = false
	body.move_and_slide()

func toChase(areaP : Area2D):
	if areaP.name == "player_hurtbox":
		body.toAreaAtt = false

func isHittingEnemy(areaP : Area2D)->void:
	
	if areaP.name == "player_hurtbox":
		MyPlayer.getHiited(body.global_position,10)
