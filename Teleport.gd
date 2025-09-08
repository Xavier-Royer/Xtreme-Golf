extends StaticBody2D

var teleport = 1
var x1 = preload("res://graphics/Teleport.png")
var x3 = preload("res://graphics/Teleportx2.png")
var x2 = preload("res://graphics/Teleportx3.png")
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

func set_amount(times):
	teleport = times
	if times == 1:
		$TextureRect.set_texture(x1)
	elif times == 2:
		$TextureRect.set_texture(x2)
	elif times == 3:
		$TextureRect.set_texture(x3)
