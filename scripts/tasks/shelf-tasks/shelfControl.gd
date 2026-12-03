extends "res://scripts/dragable/dragableControl.gd"

func _ready():
	super._ready()
	var shelf = get_node("shelf")
	for child in shelf.get_children():
		# warning-ignore:return_value_discarded
		child.connect("area_entered", Callable(self, "state_changed").bind(child.name, true))
		# warning-ignore:return_value_discarded
		child.connect("area_exited", Callable(self, "state_changed").bind(child.name, false))

func is_valid(item):
	if item.inBox and !item.inFront:
		return true
	return false

func set_valid(item, state):
	super.set_valid(item, state)
	after_validation()

func after_validation():
	if totalValid == connected.size():
		print("ok")
		$Timer.start()
		await $Timer.timeout
		TaskWithGUI.TaskWithGUICompleteTask(self)

func state_changed(area, _name, state):
	var item = area.get_parent()
	if _name == "shelf-front":
		item.inFront = state
	if "shelf-" + area.name == _name:
		item.inBox = state
