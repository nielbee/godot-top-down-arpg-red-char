extends State

const SPEED = 10
@onready var body := $"../.."
@onready var sprite := $"../../sprite"
@onready var statem := $".."
@onready var shaker := $"../../Camera2D/CameraShake"



@onready var toatt2 := false
func enter()->void:
	shaker.add_trauma(0.5)

	body.isattacking = true
	
	match body.facing:
		Vector2.DOWN:
			sprite.flip_h = false
			sprite.play("down_att")
			$"../../hitbox/hitbox_down/CollisionShape2D".disabled = false
		Vector2.UP:
			sprite.flip_h = false
			sprite.play("up_att")
			$"../../hitbox/hitbox_up/CollisionShape2D".disabled = false
		Vector2.LEFT:
			sprite.flip_h = true
			sprite.play("side_att")
			$"../../hitbox/hitbox_left/CollisionShape2D".disabled = false
		Vector2.RIGHT:
			sprite.flip_h = false
			sprite.play("side_att")
			$"../../hitbox/hidbox_rigth/CollisionShape2D".disabled = false
	await sprite.animation_finished
	if toatt2:
		statem.change_state("att2")
	else:
		statem.change_state("idle")

func exit()->void:
	$"../../hitbox/hitbox_down/CollisionShape2D".disabled = true
	$"../../hitbox/hitbox_up/CollisionShape2D".disabled = true
	$"../../hitbox/hitbox_left/CollisionShape2D".disabled = true
	$"../../hitbox/hidbox_rigth/CollisionShape2D".disabled = true
	toatt2 = false

func update(_delta:float)->void:
	body.velocity = body.facing * SPEED
	body.move_and_slide()
	if Input.is_action_just_pressed("attack"):
		toatt2 = true
