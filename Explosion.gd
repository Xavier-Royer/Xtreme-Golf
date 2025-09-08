extends StaticBody2D
var kills = true
var exploded = false
var explodeable = true
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

func break_apart(power):
	if not exploded:
		if Settings.sound:
			$AudioStreamPlayer2D.play()
		exploded = true
		$Particles2D.set_emitting(true)
		$Grass.show()
		$Explode.hide()
		$CollisionShape2D.set_disabled(true)
		var cords = self.get_name().split(' ')
		var x_cord = int(cords[0])
		var y_cord = int(cords[1])
		print(cords )
		explode_neighbors(x_cord+1,y_cord)
		explode_neighbors(x_cord-1,y_cord)
		explode_neighbors(x_cord,y_cord+1)
		explode_neighbors(x_cord,y_cord-1)
		get_parent().get_parent().set_to_grass(Vector2(x_cord,y_cord))

func explode_neighbors(x,y):
	if get_parent().has_node(str(x)+' '+str(y)):
		
		if get_parent().get_node(str(x)+' '+str(y) ).has_method('break_apart'):
			get_parent().get_node(str(x)+' '+str(y) ).break_apart(100)
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
