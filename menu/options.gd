extends Control


func _ready():
	get_settings()

func get_settings():
	var settings = get_parent().usersettings
	$OptionsContainer/MatchmakingURL.text=settings["signaling_url"]

func set_settings():
	var settings = get_parent().usersettings
	settings["signaling_url"]=$OptionsContainer/MatchmakingURL.text
	Globals.save_file("user://us.settings", settings)

func _on_OptionsAcceptButton_pressed():
	set_settings()
	get_parent().open_main()

func toggle_borderless():
	var temp = get_window().get_current_screen()
	get_window().size = DisplayServer.screen_get_size()
	get_window().position = Vector2(0,0)
	get_window().set_current_screen(temp)
	get_window().borderless = !get_window().borderless
