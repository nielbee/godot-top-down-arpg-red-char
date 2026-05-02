extends State
@onready var sprite := $"../../AnimatedSprite2D"
@onready var statem := $".."
@onready var vision := $"../../vision"
@onready var raycaster := $"../../vision_raycast"
@onready var hitboxL := $"../../hitbox_l/CollisionShape2D"
@onready var hitboxR := $"../../hitbox_r/CollisionShape2D"
@onready var body := $"../.."
@onready var raycastToPlayer := false
@onready var playerIsOnSeeRange := false
var hit = null
func enter()->void:

	hitboxL.disabled = true
	hitboxR.disabled = true
	vision.connect("body_exited",playerNotOnVision)
	vision.connect("body_entered",playerOnVisionArea)
	sprite.play("idle")


func playerNotOnVision(bodyP : CharacterBody2D)->void:
		if bodyP is MyPlayer:
			playerIsOnSeeRange = false
			raycastToPlayer = false
			#GlobalLogger.info("out of area",self)
			
			body.playerLastLocation = MyPlayer.global_position
func playerOnVisionArea(bodyP : CharacterBody2D)->void:
	playerIsOnSeeRange = true
	raycastToPlayer = true
	if bodyP.name == "Player":
		
		if raycaster.is_colliding():
			hit = raycaster.get_collider()
			#GlobalLogger.info("see : "+ hit.name)

func update(_delta:float)->void:
	hit = raycaster.get_collider()
	if hit:
		#print(hit.name)
		if hit.name == "MyPlayer" and playerIsOnSeeRange:
			statem.change_state("chase")
	if raycastToPlayer:
		raycaster.target_position = raycaster.to_local(MyPlayer.global_position)
