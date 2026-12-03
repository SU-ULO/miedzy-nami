extends Control

var currLook = LookConfiguration.new()
var ccolor = 5
#get previous config and load it

func _ready():
	for i in $"body-parts-control".get_children():
		i.connect("changePart", Callable(self, "_part_Change"))
	# warning-ignore:return_value_discarded
	$"eye-color".connect("changeEyeColor", Callable(self, "_eye_color_Change"))	
	# warning-ignore:return_value_discarded
	$"hair-color".connect("changePart", Callable(self, "_part_Change"))
	# warning-ignore:return_value_discarded	
	$"beard-color".connect("changePart", Callable(self, "_part_Change"))
	
func _part_Change(part, value):
	print(part, value)
	match(part):
		"beardColor":
			currLook.beard_color = value
			$"body-parts/beard".texture = load(currLook.getBeardPath())
		"beard":
			currLook.beard = value
			$"body-parts/beard".texture = load(currLook.getBeardPath())
		"nose":
			currLook.nose = value
			$"body-parts/nose".texture = load(currLook.getNosePath())
		"hair":
			currLook.hair = value
			$"body-parts/hair".texture = load(currLook.getHairPath())
			$"body-parts/hair".position.y = currLook.getHairPos()
		"acc":
			currLook.acc = value
			$"body-parts/accessories".texture = load(currLook.getAccPath())
		"mouth":
			currLook.mouth = value
			$"body-parts/mouth".texture = load(currLook.getMouthPath())
		"clothes":
			if value == "dress" || value == "hoodie" || value == "sweater":
				currLook.hasBottom = false
				$"body-parts/jeans".visible = false
			else:
				currLook.hasBottom = true
				$"body-parts/jeans".visible = true
			currLook.topClothes = value
			$"body-parts/clothes".texture = load(currLook.getTopClotes(1, ccolor))
		"skin":
			currLook.skin = value
			$"body-parts/skin".texture = load(currLook.getSkinPath())
			$"body-parts/body".texture = load(currLook.getBodyPath(4))
			_part_Change("mouth", currLook.mouth)
			_part_Change("eye", currLook.eye)
			$"eye-color".visible = false
		"eye":
			currLook.eye = value
			$"body-parts/eye".texture = load(currLook.getEyePath())
			var bonuspath = currLook.getEyeBonusPath()
			if bonuspath!="przykromi":
				$"body-parts/bonus".visible = true
				$"body-parts/bonus".texture = load(currLook.getEyeBonusPath())
			else:
				$"body-parts/bonus".visible = false
			$"eye-color".visible = currLook.hasColoredEyes()
		"hairColor":
			currLook.hairColor = value
			_part_Change("hair", currLook.hair)

func hideAll():
	for i in $"body-parts-control".get_children():
		i.visible = false
		
func _show_Menu(menu):
	hideAll()
	get_node("body-parts-control/" + menu + "-control").visible = true
	$"eye-color".visible = false
	$"beard-color".visible = false
	$"hair-color".visible = false
	if menu == "eye":
		$"eye-color".visible = currLook.hasColoredEyes()
	elif menu == "hair":
		$"hair-color".visible = true
	elif menu == "beard":
		$"beard-color".visible = true

func _eye_color_Change(color):
	currLook.eye_color = color
	_part_Change("eye", currLook.eye)
	

func refresh():
	$"body-parts/clothes".texture = load(currLook.getTopClotes(1, ccolor))
	$"body-parts/jeans".visible = currLook.hasBottom
	$"body-parts/eye".texture = load(currLook.getEyePath())
	var bonuspath = currLook.getEyeBonusPath()
	if bonuspath!="przykromi":
		$"body-parts/bonus".visible = true
		$"body-parts/bonus".texture = load(currLook.getEyeBonusPath())
	else:
		$"body-parts/bonus".visible = false
	$"body-parts/mouth".texture = load(currLook.getMouthPath())
	$"body-parts/hair".texture = load(currLook.getHairPath())
	$"body-parts/hair".position.y = currLook.getHairPos()
	$"body-parts/nose".texture = load(currLook.getNosePath())
	$"body-parts/skin".texture = load(currLook.getSkinPath())
	$"body-parts/body".texture = load(currLook.getBodyPath(4))
	$"body-parts/accessories".texture = load(currLook.getAccPath())
	$"body-parts/beard".texture = load(currLook.getBeardPath())

func set_random():
	currLook.set_look(currLook.get_random())
	refresh()
