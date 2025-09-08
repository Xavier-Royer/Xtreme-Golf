extends StaticBody2D

var bounce_effect = 1.6
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

func hit(from):
	if Settings.sound:
		$AudioStreamPlayer2D.play()
		$Bouncy.play()
	var direction = Vector2(0,0)
	var self_pos = self.get_global_position()
	var needs_to_move = false
	if abs(self_pos.x-from.x ) > abs(self_pos.y-from.y ):
		if self_pos.x > from.x:
			direction = Vector2(.5,0)
			#$TextureRect.set_h_grow_direction(0)
			needs_to_move = true
		else:
			direction = Vector2(-.5,0)
			#$TextureRect.set_h_grow_direction(1)
			
	else:
		if self_pos.y > from.y:
			direction = Vector2(0,.5)
			#$TextureRect.set_v_grow_direction(0)
			needs_to_move = true
		else:
			direction = Vector2(0,-.5)
			#$TextureRect.set_v_grow_direction(1)
			
			# 0 = beign 1 = end
	var t = Tween.new()
	add_child(t)
	print(needs_to_move)
	t.interpolate_property($Node2D/TextureRect,'rect_scale',Vector2(1.5,1.5),Vector2(1.5,1.5)-Vector2(abs(direction.x),abs(direction.y)) ,0.1,Tween.TRANS_LINEAR,Tween.EASE_IN)
	if needs_to_move:
		t.interpolate_property($Node2D,'position',Vector2(0,0), Vector2(0,0)+ direction*Vector2(20,20) ,0.1,Tween.TRANS_LINEAR,Tween.EASE_IN)
	t.start()
	yield(t,"tween_all_completed")
	t.interpolate_property($Node2D/TextureRect,'rect_scale',Vector2(1.5,1.5)-Vector2(abs(direction.x),abs(direction.y)),Vector2(1.5,1.5),0.1,Tween.TRANS_LINEAR,Tween.EASE_IN)
	if needs_to_move:
		t.interpolate_property($Node2D,'position',Vector2(0,0)+ direction*Vector2(20,20),Vector2(0,0) ,0.1,Tween.TRANS_LINEAR,Tween.EASE_IN)
	t.start()
	yield(t,"tween_all_completed")
	print($Node2D.position)
	t.queue_free()
	#if self_pos.x>from.x:
	#	direction = Vector2(-1,0)
	
