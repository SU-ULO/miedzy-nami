extends Node

var start

var version: String = 'native 22.04'

func read_file(file: String):
	var f := FileAccess.open(file, FileAccess.READ)
	if f == null:
		return null
	var test_json_conv = JSON.new()
	var err = test_json_conv.parse(f.get_as_text())
	f.close()
	if err == OK:
		return test_json_conv.data
	return null

func save_file(file: String, v):
	if v is Array or v is Dictionary:
		var f := FileAccess.open(file, FileAccess.WRITE)
		if f != null:
			f.store_string(JSON.stringify(v))
			f.close()
