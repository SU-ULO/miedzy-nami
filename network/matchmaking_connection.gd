extends Node

class_name Matchmaking_Connection

var wsc := WebSocketPeer.new()
var world := preload('res://scenes/school.tscn').instantiate()

var matchmaking_url: String = ''

var _connected := false
var _ended := false

signal matchmaking_connected()
signal matchmaking_disconnected()
signal matchmaking_received_message(message)
@warning_ignore("unused_signal")
signal join_room(conf)
@warning_ignore("unused_signal")
signal leave_room()
@warning_ignore("unused_signal")
signal key_changed(key)

func _init(url):
	matchmaking_url = url

func _ready():
	set_process(true)

func send_message(msg: String):
	if wsc.get_ready_state() == WebSocketPeer.STATE_OPEN:
		wsc.send_text(msg)

func end():
	if _ended:
		return
	_ended = true
	var state = wsc.get_ready_state()
	if state == WebSocketPeer.STATE_OPEN or state == WebSocketPeer.STATE_CONNECTING:
		wsc.close()
	emit_signal("matchmaking_disconnected")

func _process(_delta):
	wsc.poll()
	var state = wsc.get_ready_state()
	if state == WebSocketPeer.STATE_OPEN:
		if !_connected:
			_connected = true
			emit_signal("matchmaking_connected")
		while wsc.get_available_packet_count() > 0:
			var packet = wsc.get_packet()
			emit_signal("matchmaking_received_message", packet.get_string_from_utf8())
	elif state == WebSocketPeer.STATE_CLOSED:
		end()

func start():
	_ended = false
	_connected = false
	if wsc.connect_to_url(matchmaking_url) != OK:
		print("Unable to connect to matchmaking server")
		end()
