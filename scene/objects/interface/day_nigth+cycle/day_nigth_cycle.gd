extends CanvasModulate
var time := 0.0
var day_length := 60.0  # full cycle 10 menit 


var gradient := Gradient.new()
var PAGI : bool
func _ready():
	# 0.0 → Day (white)
	gradient.add_point(0.0, Color(1, 1, 1))
	
	# 0.25 → Sunset (orange)
	gradient.add_point(0.25, Color(1.0, 0.647, 0.465, 1.0))
	
	# 0.5 → Night (dark blue)
	gradient.add_point(0.5, Color(0.113, 0.157, 0.583, 1.0))
	
	# 0.75 → Sunrise (orange again)
	gradient.add_point(0.25, Color(1.0, 0.647, 0.465, 1.0))
	
	# 1.0 → Back to Day
	gradient.add_point(1.0, Color(1, 1, 1))


func _process(delta):
	PAGI = time < day_length / 4 and time >= 0 
	GlobalLogger.info(PAGI,self.name)
	time = fmod(time + delta, day_length)
	var t = time / day_length
	color = gradient.sample(t)
	time += delta
	#GlobalLogger.info(time,name)
	#var t = fmod(time / day_length, 1.0)
	#color = gradient.sample(t)
