extends StaticBody2D

var players
var rooms = {}
var opened = false
var players_count = {}
var player

@onready var map_res = load("res://gui/admin.tscn")
@onready var player_icon_res = load("res://gui/podsceny/admin_player.tscn")
var map = null
var disabled = false

func _ready():
	add_to_group("interactable")
	add_to_group("entities")
	for i in Globals.start.network.world.get_node("rooms").get_children():
		rooms[i.name] = [i.get_node("1").global_position, i.get_node("2").global_position]
	players = Globals.start.network.player_characters

func _process(_delta):
	if opened and !disabled:
		for i in rooms.keys():
			players_count[i] = 0
			for j in players.values():
				if in_room(j, rooms[i]) && !j.is_in_group("rip"):
					players_count[i]+=1
			for j in get_owner().get_tree().get_nodes_in_group("deadbody"):
				if in_room(j, rooms[i]) && !j.is_in_group("rip"):
					players_count[i]+=1
		if map != null:
			update_map()

func update_map():
	# hot mess but who cares :)
	
	var path
	for data in players_count.keys():
		path = "map/rooms/" + data
		
		for child in map.get_node(path).get_children():
			child.queue_free()
		
		if !disabled:
			for _iter in range(players_count[data]):
				map.get_node(path).add_child(player_icon_res.instantiate())

func Interact(body):
	disabled = Globals.start.network.comms_disabled
	player = body
	player.connect("sabotage_event", Callable(self, "refresh_gui"))
	opened = true
	map = map_res.instantiate()
	map.get_node("off").visible =  disabled
	body.get_node("GUI").add_to_canvas(map)

func EndInteraction(_body):
	if opened:
		player.get_node("GUI").clear_canvas()
		player.disconnect("sabotage_event", Callable(self, "refresh_gui"))
		player = null
		map = null
		opened = false

func in_room(who, room):
	return room[0].x < who.global_position.x && room[0].y < who.global_position.y && room[1].x > who.global_position.x && room[1].y > who.global_position.y

func refresh_gui(type):
	if type == 3 or type == 0:
		disabled = Globals.start.network.comms_disabled
		map.get_node("off").visible =  disabled
		update_map()
