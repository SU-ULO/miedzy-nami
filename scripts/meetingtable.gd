extends Node2D

var gui
var player

func _ready():
	add_to_group("interactable")
	add_to_group("entities")
	
func Interact(body):
	player = body
	gui = load("res://gui/meetingbutton.tscn").instantiate()
	gui.connect("emergency_meeting_requested", Callable(self, "call_meeting"))
	gui.meetings_left = body.meetings_left
	gui.sabotage_on = bool(body.currentSabotage != 2 && body.currentSabotage != 0)
	gui.countdown = $Timer.time_left
	player.get_node("GUI").add_to_canvas(gui)
	gui.start_gui()

func EndInteraction(body):
	if gui != null:
		body.get_node("GUI").clear_canvas()
		player = null
		gui = null

func call_meeting():
	if !player.is_in_group("rip"):
		player.meetings_left -= 1
		get_tree().get_root().get_node("Start").network.request_meeting(-1)
