extends Control

signal changeMouth(name)

func _ready():
	for i in $GridContainer.get_children():
		# warning-ignore:return_value_discarded
		i.connect("pressed", Callable(self, "_on_nose_button_pressed").bind(i.name))


func _on_nose_button_pressed(part_id):
	emit_signal("changeMouth", part_id)

func get_random():
	var x = $GridContainer.get_children()
	x.shuffle()
	emit_signal("changeMouth", x[0].name)
