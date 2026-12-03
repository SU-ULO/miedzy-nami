extends Node


func _ready():
	get_settings()

func get_settings():
	var settings = get_parent().serversettings
	$ServerSettingsContainer/ServerHidden/ServerHiddenCheckBox.button_pressed=settings["hidden"]
	$ServerSettingsContainer/ServerName/ServerNameField.text=settings["name"]

func set_settings():
	var settings = get_parent().serversettings
	settings["hidden"]=$ServerSettingsContainer/ServerHidden/ServerHiddenCheckBox.button_pressed
	settings["name"]=$ServerSettingsContainer/ServerName/ServerNameField.text
	Globals.save_file("user://ss.settings", settings)


func _on_ServerAcceptButton_pressed():
	if get_owner().get_node("Create/ServerSettingsContainer/ServerName/ServerNameField").text == "":
		get_owner().get_node("Create/AnimationPlayer").play("highlight")
	else:
		set_settings()
		get_parent()._on_start_server_requested()
