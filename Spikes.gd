extends StaticBody2D

var open = false
var kills = true
var extended = preload("res://graphics/Spikes.png")
var retracted = preload("res://graphics/SpikesRetracted.png")
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
func retract():
	#if Settings.sound:
	#	$Retracted.play()
	kills = false
	open = true
	$Spike.set_texture(retracted)
#	$CollisionShape2D.set_disabled(true)
	$CollisionShape2D.set_deferred('disabled',true)

func extend():
	#if Settings.sound:
		#$Retracted.play()
	kills = true
	open = false
	$Spike.set_texture(extended)

	$CollisionShape2D.set_deferred('disabled',false)


func get_cords():
	var cords = self.get_name().split(' ')
	return(Vector2(cords[0],cords[1]))
