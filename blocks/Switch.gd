extends Area2D

var on_switch = preload("res://graphics/onswitch.png")
var off_switch = preload("res://graphics/offswitch.png")
signal switched
var open = true
#ignal switch_off
var off = true
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func turn_on():
	#if Settings.sound:
	#	$On.play()
	$Switch.set_texture(on_switch)
	emit_signal("switched",true,get_cords())
	off = false
	
func turn_off():
	#if Settings.sound:
	#	$On.play()
	$Switch.set_texture(off_switch)
	emit_signal("switched",false,get_cords())
	off = true

func get_cords():
	var cords = self.get_name().split(' ')
	return(Vector2(cords[0],cords[1]))
#func _on_Switch_body_entered(body):
#	print("tocuhed!!!!!!!!!!!!!!!!!")
#	if off:
#		turn_on()
#	else:
#		turn_off()


func _on_Switch_area_entered(area):
	if 'live' in area.get_parent():
		if Settings.sound:
			$On.play()
		if area.get_parent().live:
			if off:
				turn_on()
			else:
				turn_off()
