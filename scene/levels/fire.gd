extends GPUParticles2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if DayCycle.time > 30 and  DayCycle.time < 50:
		emitting = true
		show()
	else:
		hide()
		emitting = false
		
