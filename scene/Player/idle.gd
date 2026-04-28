extends State

@onready var body := $"../.."
@onready var sprite := $"../../sprite"
@onready var statem := $".."
func enter()->void:
	body.isrolling = false
	body.isattacking = false

	match body.facing:
		Vector2.DOWN:
			sprite.flip_h = false
			sprite.play("down_idle")
		Vector2.UP:
			sprite.flip_h = false
			sprite.play("up_idle")
		Vector2.LEFT:
			sprite.flip_h = true
			sprite.play("side_idle")
		Vector2.RIGHT:
			sprite.flip_h = false
			sprite.play("side_idle")

func update(delta: float) -> void:
	if Input.is_action_just_pressed("roll") and !body.isrolling:
		statem.change_state("roll")
	if Input.is_action_just_pressed("attack") and !body.isattacking:
		statem.change_state("att1")
	if body.direction != Vector2.ZERO and !body.isrolling and !body.isattacking:
		statem.change_state("walk")
		
