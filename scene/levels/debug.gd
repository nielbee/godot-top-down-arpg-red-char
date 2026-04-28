extends Node2D

func _ready() -> void:
	call_deferred("_attach_player")

func _attach_player():
	if MyPlayer.get_parent():
		MyPlayer.get_parent().remove_child(MyPlayer)

	add_child(MyPlayer)
	MyPlayer.global_position = Vector2.ZERO
