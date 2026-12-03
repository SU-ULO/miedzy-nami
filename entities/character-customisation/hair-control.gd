extends Control

signal changeHair(name)

func _ready():
	for i in $GridContainer.get_children():
		# warning-ignore:return_value_discarded
		i.connect("pressed", Callable(self, "_on_hair_button_pressed").bind(i.name))

func _on_hair_button_pressed(part_id):
	emit_signal("changeHair", part_id)
	
func get_random():
	var x = $GridContainer.get_children()
	x.shuffle()
	emit_signal("changeHair", x[0].name)
