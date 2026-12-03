extends Matchmaking_Connection

class_name Client_Matchmaking

signal matchmaking_hello()
signal room_list_updated(list)
signal received_session(sess)
signal received_candidate(cand)
signal server_join_error(reason)

var clientsettings

func _init(url, settings):
	super(url)
	clientsettings = settings

func _ready():
	super._ready()
# warning-ignore:return_value_discarded
	self.connect("matchmaking_connected", Callable(self, "client_hello"))
# warning-ignore:return_value_discarded
	self.connect("matchmaking_received_message", Callable(self, "parse_matchmaking"))

func parse_matchmaking(msg:  String):
	if msg.begins_with("HELLO"):
		refresh_servers()
		emit_signal("matchmaking_hello")
		return
	elif msg.begins_with("LIST:"):
		var arr = msg.split(":", false, 1)
		if arr.size()<2: return
		var test_json_conv = JSON.new()
		if test_json_conv.parse(arr[1]) != OK: return
		var list = test_json_conv.get_data()
		if list is Array:
			emit_signal("room_list_updated", list)
	elif msg=="LEAVE":
		emit_signal("leave_room")
	elif msg.begins_with("JOIN:"):
		var arr = msg.split(":", false, 1)
		if arr.size()<2: return
		var test_json_conv = JSON.new()
		if test_json_conv.parse(arr[1]) != OK: return
		var pars = test_json_conv.get_data()
		if pars is Dictionary:
			var conf: Dictionary = pars
			if !conf.has('key') || !conf.has('webrtc'):
# warning-ignore:return_value_discarded
				send_message("LEAVE")
				return
			emit_signal("join_room", conf)
	elif msg.begins_with("CONNECTION:"):
		var arr = msg.split(":", false, 2)
		if arr.size()<3:
			return
		if arr[1]=="SESSION":
			emit_signal("received_session", arr[2])
		elif arr[1]=="CANDIDATE":
			emit_signal("received_candidate", arr[2])
		else:
			return
	elif msg.begins_with("KEY:"):
		var arr = msg.split(":", false, 1)
		if arr.size()<2: return
		emit_signal("key_changed", arr[1])
		return
	elif msg.begins_with("SERVER_JOIN_ERROR:"):
		var arr = msg.split(":", false, 1)
		emit_signal("server_join_error", arr[1])
		return

func client_hello():
	send_message("CLIENT:"+JSON.stringify({
		"username": clientsettings.username, "game_version": Globals.version
		}))

func refresh_servers():
	send_message("LIST")

func join_server(key):
	send_message("JOIN:"+key)

func send_candidate(cand: String):
	send_message("CONNECTION:CANDIDATE:"+cand)

func send_session(sess: String):
	send_message("CONNECTION:SESSION:"+sess)
