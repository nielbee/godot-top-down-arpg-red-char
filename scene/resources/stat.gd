extends Resource
class_name PlayerStatus

@export var health := 100

@export_category("Ammo")
@export var arrow := 15
@export var bomb := 3

@export_category("Have items")
@export var sword := true
@export var bow := false
@export var grapling_hook := false


const SAVE_PATH := "user://playerStat.tres"


func save_status():
	ResourceSaver.save(self, SAVE_PATH)


static func load_status() -> PlayerStatus:
	if ResourceLoader.exists(SAVE_PATH):
		return ResourceLoader.load(SAVE_PATH) as PlayerStatus
	# No save file → return fresh default
	return PlayerStatus.new()
