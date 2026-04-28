extends Sprite2D
@onready var treearea:=$Area2D
@onready var sprite := $"."
@onready var rand_wind_speed := 0.0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rand_wind_speed = randf_range(0.2,0.5)

	set("shader_parameter/wind_speed",rand_wind_speed)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is SifaPlayer:
		sprite.modulate = Color8(255, 255, 255, 128)


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is SifaPlayer:
		Color8(255, 255, 255, 255)
