extends State

@onready var body := $"../.."
@onready var sprite := $"../../sprite"
@onready var statem := $".."
@onready var shaker := $"../../Camera2D/CameraShake"
func enter()->void:
	shaker.add_trauma(0.8)
	body.isattacking = true
	match body.facing:
		Vector2.DOWN:
			sprite.flip_h = false
			sprite.play("down_att2")
			
		Vector2.UP:
			sprite.flip_h = false
			sprite.play("up_att2")

		Vector2.LEFT:
			sprite.flip_h = true
			sprite.play("side_att2")
		
		Vector2.RIGHT:
			sprite.flip_h = false
			sprite.play("side_att2")
	await sprite.animation_finished
	statem.change_state("idle")
