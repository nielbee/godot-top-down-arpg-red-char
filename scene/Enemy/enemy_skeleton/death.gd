extends State

@onready var body:= $"../.."
@onready var sprite := $"../../AnimatedSprite2D"
@onready var statem := $".."
@onready var hitboxL := $"../../hitbox_l/CollisionShape2D"
@onready var hitboxR := $"../../hitbox_r/CollisionShape2D"
@onready var raycaster := $"../../vision_raycast"
@onready var chaseTime := $Timer
@onready var vision := $"../../vision"
@onready var hurtbox:= $"../../body_hurtbox/CollisionShape2D"


func enter()->void:
	$"../../vision/CollisionShape2D".disabled = true
	$"../../body_hurtbox/CollisionShape2D".disabled = true
	$"../../attackrange/CollisionShape2D".disabled = true
	body.set_process(false)
	sprite.play("death")
	await  sprite.animation_finished
	var timer := get_tree().create_timer(2)
	await timer.timeout
	body.queue_free()
