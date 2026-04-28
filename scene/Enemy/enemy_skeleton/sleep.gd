extends State
@onready var sprite := $"../../AnimatedSprite2D"
func enter()->void:
	sprite.play("death")
