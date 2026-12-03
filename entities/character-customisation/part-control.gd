extends Control

@export var part_name = ""

signal changePart(part, name)

func _ready():
	for i in $GridContainer.get_children():
		# warning-ignore:return_value_discarded
		i.connect("pressed", Callable(self, "_on_button_pressed").bind(i.name))

func _on_button_pressed(button_id):
	emit_signal("changePart", part_name, button_id)
	
func get_random():
	var x = $GridContainer.get_children()
	x.shuffle()
	emit_signal("changePart", part_name, x[0].name)
