extends Control

signal changeEyeColor(name)

func _ready():
	for i in $GridContainer.get_children():
		# warning-ignore:return_value_discarded
		i.connect("pressed", Callable(self, "_on_eye_color_button_pressed").bind(i.name))

func _on_eye_color_button_pressed(color_id):
	emit_signal("changeEyeColor", color_id)
	
func get_random():
	var x = $GridContainer.get_children()
	x.shuffle()
	emit_signal("changeEyeColor", x[0].name)
