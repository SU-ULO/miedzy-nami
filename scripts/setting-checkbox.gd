extends HBoxContainer

var value
@export var default_value := false

func _ready():
	$CheckBox.button_pressed = default_value
	value = default_value


func _on_CheckBox_pressed():
	value = $CheckBox.button_pressed

func get_value():
	return value
func set_value(val):
	value = val
	$CheckBox.button_pressed = val
func update_label():
	pass
