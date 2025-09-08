extends StaticBody2D
var time_open = 1
var time_closed = 2
var open_speed  =0.5
var state = "closed"
var center 
var wall = true
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	center = self.get_global_position()
	open()


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
func open():
	state = "opening"
	var t = Tween.new()
	t.interpolate_property($Wall,'rect_scale', Vector2(1.5,1.5), Vector2(1,1) , open_speed,Tween.TRANS_LINEAR,Tween.EASE_IN)
	t.interpolate_property($Wall,'rect_position', Vector2(-15,-15), Vector2(-10,-10) , open_speed,Tween.TRANS_LINEAR,Tween.EASE_IN)
	t.interpolate_property($Wall,'modulate', Color(0.7,0.7,0.7,1), Color(1,1,1,1) , open_speed,Tween.TRANS_LINEAR,Tween.EASE_IN)
	
	t.connect("tween_step",self, "opening")
	add_child(t)
	t.start()
	yield(t,"tween_all_completed")
	#$CollisionShape2D.set_disabled(true)
	
	t.queue_free()
	opened()

func opened():
	state = "open"
	var t = Timer.new()
	
	t.set_wait_time(time_open)
	add_child(t)
	t.start()
	yield(t,"timeout")
	t.queue_free()
	close()

func close():
	state = "closing"
	var t = Tween.new()
	t.interpolate_property($Wall,'rect_scale', Vector2(1.0,1.0), Vector2(1.5,1.5) , open_speed,Tween.TRANS_LINEAR,Tween.EASE_IN)
	t.interpolate_property($Wall,'rect_position', Vector2(-10,-10), Vector2(-15,-15) , open_speed,Tween.TRANS_LINEAR,Tween.EASE_IN)
	t.interpolate_property($Wall,'modulate', Color(1,1,1,1), Color(0.7,0.7,0.7,1) , open_speed,Tween.TRANS_LINEAR,Tween.EASE_IN)
	
	t.connect("tween_step",self, "closing")
	add_child(t)
	t.start()
	
	yield(t,"tween_all_completed")
	#$CollisionShape2D.set_disabled(false)
	t.queue_free()
	closed()

func closed():
	state = "closed"
	var t = Timer.new()
	t.set_wait_time(time_closed)
	add_child(t)
	t.start()
	yield(t,"timeout")
	t.queue_free()
	open()

func closing(object,node,time,value):
	if time / open_speed > 0.25:
		$CollisionShape2D.set_disabled(false)
		#print('changed')

func opening(object,node,time,value):
	if time / open_speed > 0.25:
		$CollisionShape2D.set_disabled(true)
		#print('chagned')

func get_open():
	var opens = []
	var cords_list = self.get_name().split(' ')
	var cords = Vector2(cords_list[0],cords_list[1])
	var n = get_neighbor(cords.x+1,cords.y+0)
	if n:
		opens.append(n)
	n =  get_neighbor(cords.x-1,cords.y+0)
	if n:
		opens.append(n)
	n =  get_neighbor(cords.x-0,cords.y+1)
	if n:
		opens.append(n)
	n =  get_neighbor(cords.x+0,cords.y-1)
	if n:
		opens.append(n)
	return(opens)

func get_neighbor(x,y):
	if get_parent().has_node(str(x)+' '+str(y)):
		if 'open' in get_parent().get_node(str(x)+' '+str(y)):
			if get_parent().get_node(str(x)+' '+str(y)).open:
				return(get_parent().get_node(str(x)+' '+str(y)))
	return(false)
	
