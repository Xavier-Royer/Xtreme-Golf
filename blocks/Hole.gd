extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	_set_on_top(true) 



func _on_Outer_area_entered(area):
	print(area)


func _on_Outer_body_entered(body):
	print(body)
#	body.get_object()
	#body.velocity = Vector2.ZERO
	#get_node(body)
