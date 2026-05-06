extends CanvasLayer
func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS


func  _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		get_tree().paused = false
		queue_free()
