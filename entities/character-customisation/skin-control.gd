extends Control

signal changeSkin(number)

func _ready():
	# warning-ignore:return_value_discarded
	$skin1.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("1"))
	# warning-ignore:return_value_discarded
	$skin2.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("2"))
	# warning-ignore:return_value_discarded
	$skin3.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("3"))
	# warning-ignore:return_value_discarded
	$skin4.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("4"))
	# warning-ignore:return_value_discarded
	$skin5.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("5"))
	# warning-ignore:return_value_discarded
	$skin6.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("6"))
	# warning-ignore:return_value_discarded
	$skin7.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("7"))
	# warning-ignore:return_value_discarded
	$skin8.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("8"))
	# warning-ignore:return_value_discarded
	$skin9.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("9"))
	# warning-ignore:return_value_discarded
	$skin10.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("10"))
	# warning-ignore:return_value_discarded
	$skin11.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("11"))
	# warning-ignore:return_value_discarded
	$skin12.connect("pressed", Callable(self, "_on_skin_button_pressed").bind("12"))
	
func _on_skin_button_pressed(number):
	emit_signal("changeSkin", number)
	
func get_random():
	var rng = RandomNumberGenerator.new()
	rng.randomize()
	emit_signal("changeSkin", str(rng.randi() % 12 + 1))

