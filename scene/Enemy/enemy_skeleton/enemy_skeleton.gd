extends CharacterBody2D	
@onready var playerLastLocation := Vector2.ZERO
@onready var lastPlayerPosition := Vector2.ZERO
@onready var statem := $StateMachine
@onready var sprite:= $AnimatedSprite2D
# Called when the node enters the scene tree for the first time.


func _on_body_hurtbox_area_entered(area: Area2D) -> void:
	if (area.is_in_group("PLAYER_HITBOX")) : 
		hurt()

func hurt()->void:
	var distToknockback := MyPlayer.global_position - global_position
	velocity = -distToknockback.normalized()*100 #add knockback effect
	move_and_slide()
	MyPlayer.attackConnected()
	sprite.material.set("shader_parameter/active",true)
	var timer := get_tree().create_timer(0.3)
	await  timer.timeout
	sprite.material.set("shader_parameter/active",false)
	
