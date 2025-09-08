extends Node2D
onready var current_screen = $Home
var best_strokes = [null,'locked','locked','locked','locked']
var star_scores = [[15,20,25],[15,25,30],[20,27,34],[25,35,50],[65,75,95]]
var grey_star = preload("res://graphics/greystar.png")
var yellow_star = preload("res://graphics/YellowStar.png")
var locked = preload("res://graphics/LevelLocked.png")
var unlocked = preload("res://graphics/LevelCompleteHover.png")
var sound_on = preload("res://ui Graphics/flatDark/flatDark12.png")
var sound_off = preload("res://ui Graphics/flatDark/flatDark14.png")
# MY HIGHSCORES LEVEL1: 12 strokes 
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	#trans_screen($GameScreen)
	#save_levels()
	load_levels()
	$GameScreen.connect('home',self,"home_menu")
	$GameScreen.connect('level_complete',self,'update_levels')
	set_buttons()
	
func set_buttons():
	load_levels()
	var num = 0 
	for b in get_tree().get_nodes_in_group("level_button"):
		if  not b.is_connected('pressed', self, 'set_level'):
			b.connect('pressed', self, 'set_level',[b.name])
		b.get_child(2).set_text(str(num+1))
		if str(best_strokes[num]) == 'locked':
			b.get_child(3).hide()
			b.get_child(0).hide()
			b.get_material().set_shader_param('offset',Vector3(0,0,0))
			b.get_child(1).hide()
			b.set_disabled(true)
			b.get_child(2).set_position(Vector2(80,90))
			b.set_focused_texture(locked)
		elif  best_strokes[num] == null:
			b.get_child(3).hide()
			b.get_material().set_shader_param('offset',Vector3(0.2,0.2,0.2))
			b.get_child(0).show()
			b.get_child(0).set_text('Incomplete')
			b.get_child(2).set_position(Vector2(81,63))
		#	b.get_child(0).get_font().set_size(10)
			b.get_child(1).hide()
			b.set_disabled(false)
			b.set_focused_texture(unlocked)
		else:
			b.set_focused_texture(unlocked)
			b.get_material().set_shader_param('offset',Vector3(0,0,0))
			b.get_child(0).set_text('High Score:')
			b.get_child(2).set_position(Vector2(81,63))
		#	b.get_child(0).set_theme_item(2, 'size',Label, 12)
			b.get_child(0).show()
			b.get_child(1).set_text(str(best_strokes[num]))
			b.get_child(1).show()
			b.set_disabled(false)
			var stars = 0 
			for i in star_scores[num]:
				if best_strokes[num] <= i:
					stars +=1
			for s in range(3):
				b.get_child(3).show()
				if s < stars:
					b.get_child(3).get_node(str(s+1)).set_texture(yellow_star)
				else:
					b.get_child(3).get_node(str(s+1)).set_texture(grey_star)
				
			
		num +=1 

func get_stars(stokes,course):
	var stars = 0 
	for i in 3:
		if star_scores[course][i] >= stokes:
			stars +=1
	return(stars)

		
	



func trans_screen(screen):
	var t = Tween.new()
	t.interpolate_property(current_screen,'position' ,Vector2(0,0),Vector2(1024,0),0.7,Tween.TRANS_BACK,Tween.EASE_IN_OUT)
	add_child(t)
	t.start()
	yield(t,"tween_all_completed")
	current_screen = screen
	t.interpolate_property(screen,'position' ,Vector2(1024,0),Vector2(0,0),0.7,Tween.TRANS_BACK,Tween.EASE_IN_OUT)
	t.start()
	yield(t,"tween_all_completed")
	t.queue_free()
	return(true)

func set_level(number):
	play_click()
	$GameScreen.reset_vars()
	$GameScreen.set_level(int(number)-1)
	trans_screen($GameScreen)

func home_menu():
	set_buttons()
	trans_screen($Home)



func load_levels():
	var file = File.new()
	if file.file_exists("user://progress"):
		file.open("user://progress", File.READ)
		best_strokes = file.get_var()
		file.close()
	best_strokes= [0,0,0,0,0] 
		

func save_levels():
	var file = File.new()
	file.open("user://progress", File.WRITE)
	file.store_var(best_strokes)
	file.close()
	
func update_levels(stroke_number,course_number):
	if best_strokes[course_number] == null:
		best_strokes[course_number] = stroke_number
		
		if len(best_strokes) != course_number+1:
			best_strokes[course_number+1] = null
	elif best_strokes[course_number] > stroke_number:
		best_strokes[course_number] = stroke_number
	save_levels()


func _on_Settings_pressed():
	play_click()
	if Settings.sound:
		$Settings/Sound.set_normal_texture(sound_off)
	else:
		$Settings/Sound.set_normal_texture(sound_on)
	trans_screen($Settings)


func _on_Home_pressed():
	play_click()
	trans_screen($Home)


func _on_Music_on_pressed():
	
	if Settings.sound:
		$Settings/Sound.set_normal_texture(sound_on)
		Settings.sound = false
		Settings.save_settings()
		
	else:
		$Settings/Sound.set_normal_texture(sound_off)
		Settings.sound = true
		Settings.save_settings()
	play_click()

func play_click():
	if Settings.sound:
		#print('played')
		$AudioStreamPlayer.play()
		#yield($AudioStreamPlayer,"finished")
		#$AudioStreamPlayer.stop()

func next_level(level_on):
	var t = Tween.new()
	
	t.interpolate_property($GameScreen,'position' ,Vector2(0,0),Vector2(1024,0),0.7,Tween.TRANS_BACK,Tween.EASE_IN_OUT)
	add_child(t)
	t.start()
	yield(t,"tween_all_completed")
	$GameScreen.reset_vars()
	$GameScreen.set_level(level_on+1)
	t.interpolate_property($GameScreen,'position' ,Vector2(1024,0),Vector2(0,0),0.7,Tween.TRANS_BACK,Tween.EASE_IN_OUT)
	t.start()
	yield(t,"tween_all_completed")
	t.queue_free()
	return(true)
