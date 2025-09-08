extends Node
var sound = true

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	load_settings()


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

func load_settings():
	var file = File.new()
	if file.file_exists("user://sound"):
		file.open("user://sound", File.READ)
		sound = file.get_var()
		file.close()
		
	
	
func save_settings():
	var file = File.new()
	file.open("user://sound", File.WRITE)
	file.store_var(sound)
	file.close()
	
