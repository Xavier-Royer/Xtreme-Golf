extends KinematicBody2D


var color_ramp = preload("res://PowerRamp.tres")

var x_room  =15
var y_room =15
var mouse_start_pos 
var pressing
var hole
var bluehole
var velocity = Vector2.ZERO
var win_play = Vector2(0.1,0.1)
var top_speed = 20
var spin_speed = 0 
var hole_in
var live = false
signal scored
signal dead
signal backone
signal ball_hit

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.
	$Arrow.hide()
	#$AnimationPlayer.connect("animation_finished",self,"rolling_done")


func _input(event):
	if Input.is_action_just_pressed("cilck"):
		var mouse_pos = get_global_mouse_position()
		var ball_pos = self.get_global_position()
		if mouse_pos.x < ball_pos.x +x_room and mouse_pos.x > ball_pos.x -x_room and mouse_pos.y < ball_pos.y + y_room and mouse_pos.y > ball_pos.y - y_room:
			print("clicking")
			mouse_start_pos = mouse_pos
			pressing = true
			$Arrow.show()
			#print(self.get_global_position())
	if Input.is_action_just_released("cilck"):
		#print('released')
		if pressing:
			var mouse_pos =  get_global_mouse_position()
			velocity = Vector2(mouse_start_pos.x-mouse_pos.x,  mouse_start_pos.y-mouse_pos.y)
			velocity  = velocity.normalized()
			var power = min( (abs(mouse_start_pos.x-mouse_pos.x-7) + abs(mouse_start_pos.y-mouse_pos.y)) ,125 )
			
			power /=2.8
			spin_speed  =power/10
			#$AnimationPlayer.set_speed(power/20)
			#$AnimationPlayer.play("rolling",-1,power*5)
			
			
			pressing = false
			velocity *= power
			$Arrow.hide()
			emit_signal('ball_hit')
			if Settings.sound:
				$ballHit.set_volume_db(-10 +(power*0.1))
				$ballHit.play()

func _physics_process(delta):
	#$CollisionShape2D.set_scale($Ball.get_scale())
	#velocity = move_and_slide(velocity)
	if live:
		var bhole_pos
	
		var hole_pos = hole.get_global_position()- Vector2(0,00) 
		var ball_pos = self.get_global_position()
		var grav_direction = Vector2(hole_pos.x-ball_pos.x,  hole_pos.y-ball_pos.y)
		var gravity =  (abs(hole_pos.x-ball_pos.x) + abs(hole_pos.y-ball_pos.y))
		var strenght = 80*pow(0.52,gravity)
		var ball_size =  10*pow(0.5,gravity)
		if bluehole:
		
			bhole_pos = bluehole.get_global_position()
			var bball_pos = self.get_global_position()
			var bgrav_direction = Vector2(bhole_pos.x-bball_pos.x,  bhole_pos.y-bball_pos.y)
			var bgravity =  (abs(bhole_pos.x-bball_pos.x) + abs(bhole_pos.y-bball_pos.y))
			if 80*pow(0.5,bgravity) >strenght:
				grav_direction =bgrav_direction
			
			strenght =max( 80*pow(0.52,bgravity), strenght)
			#print(strenght)
			ball_size = max(  10*pow(0.5,bgravity), ball_size)
	
		spin_speed *=0.8
	#print(ball_size)
	#print(strenght)
	#if abs(velocity.x) + abs(velocity.y) >5:
		#velocity *= 1-strenght
		$Ball.set_scale(Vector2(max(1-(ball_size),0), max(1-(ball_size),0)))
		$CollisionShape2D.set_scale($Ball.get_scale()+ Vector2(0.2,0.2))
	
		strenght = min(strenght,1.0)
		if strenght <1.5 or abs(velocity.x) + abs(velocity.y) >5:
			velocity += strenght*grav_direction
		if  abs(velocity.x) + abs(velocity.y) > 5:
			velocity *= max(1-strenght,0.3)
	#print(strenght)
		var collision_info = move_and_collide(velocity)
		velocity *= Vector2(0.85,0.85)
		if collision_info:
			if 'wall' in  collision_info.collider:
				if Settings.sound:
					$Hit.set_volume_db(-7+(0.5*(abs(velocity.x)+abs(velocity.y))))
					print($Hit.get_volume_db())
					$Hit.play()
			if not 'teleport'  in collision_info.collider:
				velocity = velocity.bounce(collision_info.normal)
				if 'bounce_effect' in collision_info.collider:
					velocity = velocity * collision_info.collider.bounce_effect
					collision_info.collider.hit(self.get_global_position())
			spin_speed *=4
			if "state" in collision_info.collider:
				#print(collision_info.collider.get('state'))
				print('states in ')
				if collision_info.collider.get('state') == "closing" and abs(velocity.x) + abs(velocity.y) <2:
				#var center = collision_info.collider.get('center')
					
					var center = collision_info.collider.get_position()
					var up_dist = abs((center.y+15)-ball_pos.y)
					var down_dist = abs((center.y-15)-ball_pos.y)
					var left_dist = abs((center.x-15)-ball_pos.x)
					var right_dist = abs((center.x+15)-ball_pos.x)

#					if right_dist < left_dist and right_dist < up_dist and right_dist < down_dist:
#						self.translate(Vector2(right_dist+1,0))
#					elif left_dist < right_dist and left_dist < up_dist and left_dist <down_dist:
#						self.translate(Vector2(-left_dist-1,0))
#					elif up_dist < right_dist and up_dist < left_dist and up_dist < down_dist:
#						self.translate(Vector2(0,up_dist+1))
#					else:
#						self.translate(Vector2(0,-down_dist-1))
					var open_poses = collision_info.collider.get_open()
					var closete = null
					var closest_dist = 999
					var self_pos = self.get_global_position()
					for i in open_poses:
						var pos = i.get_global_position()
						var dist = abs(self_pos.x-pos.x)+abs(self_pos.y-pos.y)
						if dist  < closest_dist:
							closest_dist = dist
							closete = i
					self.look_at(closete.get_global_position())
					print(closete.name)
					var vel = $LookAhead.get_global_position() -self_pos
					vel = vel.normalized()
					self.set_position(closete.get_global_position()- (vel*Vector2(2,2)))
					
					
					
				#	print(open_poses)
				#	print('open places')
				#	self.translate(Vector2(1,1))
				
			if "breakable" in collision_info.collider:
				if abs(velocity.x)+abs(velocity.y) > 15:
					collision_info.collider.break_apart(abs(velocity.x)+abs(velocity.y))
					#velocity *= 0.7
			if "explodeable" in collision_info.collider:
				collision_info.collider.break_apart(abs(velocity.x)+abs(velocity.y))
			
			if 'kills' in collision_info.collider:
				if collision_info.collider.kills:
					die()
			if 'teleport' in collision_info.collider:
				back_one(collision_info.collider)
			#If angle is 45 than angle is 135
		#$Ball.set_rotation(spin_speed+$Ball.get_rotation())
	
		if ball_pos.x < hole_pos.x + win_play.x and ball_pos.x > hole_pos.x -win_play.x and ball_pos.y < hole_pos.y + win_play.y and ball_pos.y > hole_pos.y-win_play.y :
			if abs(velocity.x) + abs(velocity.y) < top_speed:
				print(" red Win")
				hole_in  ='red'
				emit_signal("scored")
				velocity = Vector2.ZERO
				live = false
		if bhole_pos:
			if ball_pos.x < bhole_pos.x + win_play.x and ball_pos.x > bhole_pos.x -win_play.x and ball_pos.y < bhole_pos.y + win_play.y and ball_pos.y > bhole_pos.y-win_play.y :
				if abs(velocity.x) + abs(velocity.y) < top_speed:
					print(" blue Win")
					emit_signal("scored")
					hole_in  ='blue'
					velocity = Vector2.ZERO
					live = false
	
	
	#print(test)
		if pressing:
			$Arrow.look_at(get_global_mouse_position())
			
			

			
			
			var mouse_pos =  get_global_mouse_position()
			mouse_start_pos #=#self.get_global_position()
			var ball_center = self.get_global_position()
			var power = min( (abs(mouse_start_pos.x-mouse_pos.x-7) + abs(mouse_start_pos.y-mouse_pos.y-0)) ,100 )
			$Arrow/color.modulate = color_ramp.interpolate((power-15)/125)
			$Arrow/arrow.modulate = color_ramp.interpolate((power-15)/125)
			$Arrow/color.set_size(Vector2(   max( -15+ min(max(abs(ball_center.x-mouse_pos.x) , abs(ball_center.y-mouse_pos.y)),125) ,5)   ,5))
			if $Arrow/color.get_size().x > 0:	
				$Arrow/color.material.set_shader_param('thicknes'  ,Vector2(1/$Arrow/color.get_size().x,0.2))
	
func rolling_done(anmiation):
	print("done")
	$AnimationPlayer.play("rolling",-1,max(abs(velocity.x),abs(velocity.y))*5)


func die():
	
	emit_signal('dead')
	$Particles2D.set_emitting(true)
	$Ball.hide()
	live = false
	velocity = Vector2.ZERO

func back_one(teleporter):
	if Settings.sound:
		teleporter.get_node('Long').play()
	live = false
	velocity = Vector2.ZERO
	var t = Timer.new()
	add_child(t)
	var tel_pos = teleporter.get_global_position()
	var dir = self.get_global_position()-tel_pos
	dir = dir.normalized()
	self.set_position(tel_pos + (dir*15))
	self.look_at(teleporter.get_global_position())
	self.set_rotation(self.get_rotation()+deg2rad(90))
	
	
	
	#print(Vector2(-5,-5).normalized())
	#print(dir)
	#print('dire')
	#if self.get_global_position().x < tel_pos.x:
		#dir.x = -1
	#	self.set_position(tel_pos- Vector2(15,0))
	#elif self.get_global_position().y < tel_pos.y:
		#dir.y = -1
	var q = Tween.new()
	q.interpolate_property($Ball,'rect_scale',Vector2(0.8,0.8),Vector2(0.2,0.2),7,Tween.TRANS_EXPO,Tween.EASE_IN)
	add_child(q)
	q.start()
	for x in 12:
		if x != 0:
			self.translate(dir*((.33*(x-1))-3))
		self.look_at(teleporter.get_global_position())
		self.set_rotation(self.get_rotation()+deg2rad(90))
		
		for i in (120/(x+1)):
			
			self.set_rotation(self.get_rotation()+deg2rad(-3*(x+1)))
			var self_pos = self.get_global_position()
			var dire = $LookAhead.get_global_position()
			var vel = dire -self_pos
			vel = vel.normalized()
			
			self.translate(vel)
			t.set_wait_time(0.01)
			t.start()
			yield(t,"timeout")
	if Settings.sound:
		teleporter.get_node('End').play()
	q.queue_free()
	
	
	
	
#
#	var pos = teleporter.get_global_position()
#	var ball_pos = self.get_global_position()
#	var direction = pos-ball_pos
#	var t = Tween.new()
#	add_child(t)
#	var q = Tween.new()
#	add_child(q)
#	q.interpolate_property(self,'scale',Vector2(.8,.8),Vector2(0,0),10,Tween.TRANS_LINEAR,Tween.EASE_IN)
#	q.start()
#	for i in 10:
#		print( (10.0-i) /40)
#		var time = 0.0005*pow(2,(10-i))
#		print(time)
#		t.interpolate_property(self,'position',self.get_position(),pos+Vector2(20-2*i,0),time,Tween.TRANS_LINEAR,Tween.EASE_IN)
#		t.start()
#		yield(t,"tween_all_completed")
#		t.interpolate_property(self,'position',self.get_position(),pos+Vector2(0,20-2*i),time,Tween.TRANS_LINEAR,Tween.EASE_IN)
#		t.start()
#		yield(t,"tween_all_completed")
#		t.interpolate_property(self,'position',self.get_position(),pos+Vector2(-20+2*i,0),time,Tween.TRANS_LINEAR,Tween.EASE_IN)
#		t.start()
#		yield(t,"tween_all_completed")
#		t.interpolate_property(self,'position',self.get_position(),pos+Vector2(0,-20+2*i),time,Tween.TRANS_LINEAR,Tween.EASE_IN)
#		t.start()
#		yield(t,"tween_all_completed")
#	t.queue_free()
#	q.queue_free()
	self.hide()
	$Ball.set_scale(Vector2(0.8,0.8))
	emit_signal('backone',teleporter.teleport)
	yield(q,"tween_all_completed")
	q.queue_free()
	$Ball.set_scale(Vector2(0.8,0.8))
	#$Particles2D.set_emitting(true)
	#$Ball.hide()
	
	
	
