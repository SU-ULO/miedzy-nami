extends Node2D

var count

func _ready():
	count = $tablica_czysta.get_child_count()
	
func imDone():
	count -= 1
	if count == 0:
		$Timer.start()
		await $Timer.timeout
		TaskWithGUI.TaskWithGUICompleteTask(self)
