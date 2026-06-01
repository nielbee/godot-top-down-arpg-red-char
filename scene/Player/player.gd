extends CharacterBody2D

class_name SifaPlayer
@onready var sprite := $sprite
@onready var isrolling := false
@onready var isattacking := false
@onready var playerSt : PlayerStatus
@onready var playerCam := $Camera2D
@onready var statem := $StateMachine
@onready var pauseMenu := preload("res://scene/user_interface/in_game.tscn")
@onready var shaker:= $Camera2D/CameraShake


const SPEED = 100.0
const JUMP_VELOCITY = -400.0
var direction : Vector2
var facing := Vector2.DOWN

func _ready() -> void:
	#effect.connect("animation_finished",hideeffect)
	playerSt = PlayerStatus.load_status()
	#print(playerSt.health)
	#
	#playerSt.health = 50
	#playerSt.save_status() <- how to use save and load

func attackConnected():
	shaker.add_trauma(0.5)
	#effect.show()
	#effect.play("impact")

func hideeffect():
	pass
	#effect.hide()

func getHiited(enemyDir : Vector2, hitDamage : int):
	velocity = enemyDir-global_position.normalized() * 120
	move_and_slide()
	sprite.material.set("shader_parameter/active",true)
	shaker.add_trauma(0.5)
	playerSt.health -= hitDamage
	var timer := get_tree().create_timer(0.4)
	await timer.timeout
	sprite.material.set("shader_parameter/active",false)
	


func _physics_process(delta: float) -> void:
	
	var dirx := Input.get_axis("ui_left","ui_right")
	var diry := Input.get_axis("ui_up","ui_down")
	direction = Vector2(dirx,diry).normalized()
	if direction!= Vector2.ZERO:
		facing=get_4dir(velocity)
		
	##offset camera a little
	#if dirx > 0 :	
		#playerCam.set("drag_horizontal_offset", lerpf(0.0,2.0,0.1))
	#elif dirx < 0 :
		#playerCam.set("drag_horizontal_offset", lerpf(0.0,-2.0,0.1))
	#if diry > 0 :	
		#playerCam.set("drag_vertical_offset", lerpf(0.0,1.0,0.2))
	#elif diry < 0 :
		#playerCam.set("drag_vertical_offset", lerpf(0.0,-1.0,0.2))
func get_4dir(velocity: Vector2) -> Vector2:
	if abs(velocity.x) > abs(velocity.y):
		return Vector2.RIGHT if velocity.x > 0 else Vector2.LEFT
	else:
		return Vector2.DOWN if velocity.y > 0 else Vector2.UP

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		add_child(pauseMenu.instantiate())
		get_tree().paused=true
		
