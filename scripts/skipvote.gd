extends Button

var id = -1
var totalvotes = 0
@onready var vote = load("res://gui/meeting/Vote.tscn")

signal chosen(id)

func _on_S_pressed():
	emit_signal("chosen", id)

func set_vote(color):
	totalvotes += 1
	var instance = vote.instantiate()
	var vote_sb = instance.get_theme_stylebox("panel", "").duplicate()
	vote_sb.bg_color = Color(color)
	instance.add_theme_stylebox_override("panel", vote_sb)
	get_node("SH").add_child(instance)
	get_owner().toggle_confirm_buttons()
