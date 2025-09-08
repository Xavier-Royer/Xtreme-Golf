extends StaticBody2D

var breakable = true
var exploded = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func break_apart(power):
	if not exploded:
		$AudioStreamPlayer2D.play()
		$Particles2D.set_emitting(true)
		$Particles2D2.set_emitting(true)
		$Grass.show()
		$Wall.hide()
		$CollisionShape2D.set_disabled(true)
		exploded = true
		var cords = self.get_name().split(' ')
		var x_cord = int(cords[0])
		var y_cord = int(cords[1])
		get_parent().get_parent().set_to_grass(Vector2(x_cord,y_cord))
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
