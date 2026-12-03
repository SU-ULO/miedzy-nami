extends Control

signal changeAcc(name)

func _ready():
	for i in $GridContainer.get_children():
		# warning-ignore:return_value_discarded
		i.connect("pressed", Callable(self, "_on_acc_button_pressed").bind(i.name))

func _on_acc_button_pressed(part_id):
	emit_signal("changeAcc", part_id)

func get_random():
	var x = $GridContainer.get_children()
	x.shuffle()
	emit_signal("changeAcc", x[0].name)
