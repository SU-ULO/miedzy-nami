extends Control

var station
var player

func _ready():
	for i in $buttons.get_children():
		# warning-ignore:return_value_discarded
		i.connect("pressed", Callable(self, "showMenu").bind(i.name))
	
func hideAll():
	for i in $menus.get_children():
		i.visible = false

func showMenu(menu_name):
	hideAll()
	$menus.get_node(menu_name + "-menu").visible = true
	if menu_name == "look":
		$menus.get_node("look-menu").refresh()
