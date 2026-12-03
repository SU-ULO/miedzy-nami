extends Node2D

var currLook = LookConfiguration.new()

func _ready():
	#currLook = get_parent().currLook
	pass
func stopWalk():
	$body.stop()
	$spodnie.stop()
	$"clothes-top".stop()
	$face/eyes.stop()
	$"face/eyes/eye-bonus".stop()
	$face/nose.stop()
	$face/mouth.stop()
	$body.frame = 1
	$spodnie.frame = 1
	$"clothes-top".frame = 1
	$face/eyes.frame = 1
	$"face/eyes/eye-bonus".frame = 1
	$face/nose.frame = 1
	$face/mouth.frame = 1
	$face/acc.frame = 1

func startWalk():
	$body.play()
	$spodnie.play()
	$"clothes-top".play()
	$face/eyes.play()
	$"face/eyes/eye-bonus".play()
	$face/nose.play()
	$face/mouth.play()
	$face/acc.play()

func loadLook():
	$spodnie.visible = currLook.hasBottom
	for i in $"clothes-top".sprite_frames.get_animation_names():
		$"clothes-top".sprite_frames.clear(i)

	for i in $body.sprite_frames.get_animation_names():
		$body.sprite_frames.clear(i)
		
	for i in $face/eyes.sprite_frames.get_animation_names():
		$face/eyes.sprite_frames.clear(i)
	
	for i in $"face/eyes/eye-bonus".sprite_frames.get_animation_names():
		$"face/eyes/eye-bonus".sprite_frames.clear(i)
		
	for i in $face/nose.sprite_frames.get_animation_names():
		$face/nose.sprite_frames.clear(i)
		
	for i in $face/mouth.sprite_frames.get_animation_names():
		$face/mouth.sprite_frames.clear(i)
	
	for i in $face/acc.sprite_frames.get_animation_names():
		$face/acc.sprite_frames.clear(i)		
		
	for i in $wlosy/hair.sprite_frames.get_animation_names():
		$wlosy/hair.sprite_frames.clear(i)	
				
	$body.sprite_frames.add_frame("walk side", load(currLook.getBodyPath(2)))
	$body.sprite_frames.add_frame("walk side", load(currLook.getBodyPath(1)))
	$body.sprite_frames.add_frame("walk side", load(currLook.getBodyPath(3)))
	$body.sprite_frames.add_frame("walk side", load(currLook.getBodyPath(1)))
	$body.sprite_frames.add_frame("walk front", load(currLook.getBodyPath(4)))
	$body.sprite_frames.add_frame("walk back", load(currLook.getBodyPath(4)))
	$"clothes-top".sprite_frames.add_frame("walk front", load(currLook.getTopClotes(2, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk front", load(currLook.getTopClotes(1, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk front", load(currLook.getTopClotes(3, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk front", load(currLook.getTopClotes(1, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk side", load(currLook.getTopClotes(5, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk side", load(currLook.getTopClotes(4, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk side", load(currLook.getTopClotes(6, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk side", load(currLook.getTopClotes(4, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk back", load(currLook.getTopClotes(8, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk back", load(currLook.getTopClotes(7, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk back", load(currLook.getTopClotes(9, get_parent().color)))
	$"clothes-top".sprite_frames.add_frame("walk back", load(currLook.getTopClotes(7, get_parent().color)))
	$face.texture = load(currLook.getSkinPath())
	$face/eyes.sprite_frames.add_frame("front", load(currLook.getEyePath(1)))
	$face/eyes.sprite_frames.add_frame("side", load(currLook.getEyePath(2)))
	if currLook.getEyeBonusPath() != "przykromi":
		$"face/eyes/eye-bonus".visible = true
		$"face/eyes/eye-bonus".sprite_frames.add_frame("front", load(currLook.getEyeBonusPath(1)))
		$"face/eyes/eye-bonus".sprite_frames.add_frame("side", load(currLook.getEyeBonusPath(2)))
	else:
		$"face/eyes/eye-bonus".visible = false
	$spodnie.frame = 0
	$body.frame = 0
	$"clothes-top".frame = 0
	$body.play()
	$spodnie.play()
	$"clothes-top".play()
	$face/nose.sprite_frames.add_frame("front", load(currLook.getNosePath()))
	$face/nose.sprite_frames.add_frame("side", load(currLook.getNosePath(2)))
	$face/mouth.sprite_frames.add_frame("front", load(currLook.getMouthPath()))
	$face/mouth.sprite_frames.add_frame("side", load(currLook.getMouthPath(2)))
	$face/acc.sprite_frames.add_frame("front", load(currLook.getAccPath()))
	$face/acc.sprite_frames.add_frame("side", load(currLook.getAccPath(2)))
	$wlosy/hair.sprite_frames.add_frame("front", load(currLook.getHairPath()))
	$wlosy/hair.sprite_frames.add_frame("side", load(currLook.getHairPath(2)))
	$wlosy/hair.sprite_frames.add_frame("back", load(currLook.getHairPath(3)))
	if $wlosy/hair.animation == "side":
		$wlosy/hair.position.y = 340
		if $wlosy/hair.flip_h == false:
			$wlosy/hair.position.x = -80
		else:
			$wlosy/hair.position.x = 80
	elif $wlosy/hair.animation == "back":
		$wlosy/hair.position.x = 0
		$wlosy/hair.position.y = 340
	else:
		$wlosy/hair.position.x = 0
		$wlosy/hair.position.y = currLook.getHairPos()

func lookRight():
	$"clothes-top".z_index = 0
	$body.z_index = 0
	$face.flip_h = false
	$wlosy/hair.position.y = 340
	$wlosy/hair.position.x = -80
	$body.flip_h = false
	$body.animation = "walk side"
	$spodnie.flip_h = false
	$spodnie.animation = "walk side"
	$"clothes-top".flip_h = false
	$"clothes-top".animation = "walk side"
	$face/eyes.animation = "side"
	$face/eyes.flip_h = false
	$"face/eyes/eye-bonus".animation = "side"
	$"face/eyes/eye-bonus".flip_h = false
	$face/nose.flip_h = false
	$face/nose.animation = "side"
	$face/mouth.animation = "side"
	$face/mouth.flip_h = false
	$wlosy/hair.flip_h = false
	$wlosy/hair.animation  = "side"
	$wlosy/acc.flip_h = false
	$wlosy/acc.animation  = "side"
func lookLeft():
	$"clothes-top".z_index = 0
	$body.z_index = 0
	$face.flip_h = true
	$wlosy/hair.position.y = 340
	$wlosy/hair.position.x = 80
	$body.flip_h = true
	$body.animation = "walk side"
	$spodnie.flip_h = true
	$spodnie.animation = "walk side"
	$"clothes-top".flip_h = true
	$"clothes-top".animation = "walk side"
	$face/eyes.animation = "side"
	$face/eyes.flip_h = true
	$"face/eyes/eye-bonus".animation = "side"
	$"face/eyes/eye-bonus".flip_h = true
	$face/nose.flip_h = true
	$face/nose.animation = "side"
	$face/mouth.animation = "side"
	$face/mouth.flip_h = true
	$wlosy/hair.flip_h = true
	$wlosy/hair.animation  = "side"
	$wlosy/acc.flip_h = true
	$wlosy/acc.animation  = "side"
func lookFront():
	$"clothes-top".z_index = 1
	$body.z_index = 1
	$face.flip_h = false
	$wlosy/hair.position.y = currLook.getHairPos()
	$wlosy/hair.position.x = 0
	$body.flip_h = false
	$body.animation = "walk front"
	$spodnie.flip_h = false
	$spodnie.animation = "walk front"
	$"clothes-top".flip_h = false
	$"clothes-top".animation = "walk front"
	$face/eyes.animation = "front"
	$"face/eyes/eye-bonus".animation = "front"
	$face/nose.flip_h = false
	$face/nose.animation = "front"
	$face/mouth.animation = "front"
	$wlosy/hair.flip_h = false
	$wlosy/hair.animation  = "front"
	$wlosy/acc.flip_h = false
	$wlosy/acc.animation  = "front"
func lookBack():
	$"clothes-top".z_index = 0
	$body.z_index = 0
	$wlosy/hair.position.x = 0
	$wlosy/hair.position.y = 340
	$face.flip_h = true
	$body.flip_h = false
	$body.animation = "walk back"
	$spodnie.flip_h = false
	$spodnie.animation = "walk back"
	$"clothes-top".flip_h = false
	$"clothes-top".animation = "walk back"
	$face/eyes.animation = "back"
	$"face/eyes/eye-bonus".animation = "back"
	$face/nose.flip_h = false
	$face/nose.animation = "back"
	$face/mouth.animation = "back"
	$wlosy/hair.flip_h = false
	$wlosy/hair.animation  = "back"
	$wlosy/acc.flip_h = false
	$wlosy/acc.animation  = "back"
