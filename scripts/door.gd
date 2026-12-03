extends StaticBody2D


func _ready():
	$AnimatedSprite2D.stop()
	$AnimatedSprite2D.frame = 0

func close_door():
	$AnimatedSprite2D.animation = "close"
	$AnimatedSprite2D.play()
	
	$occluder.visible = true
	$hitbox.disabled = false
	
	$Timer.start(10)
	await $Timer.timeout
	open_door()
	get_tree().get_root().get_node("Start").network.request_end_sabotage(2)

func open_door():
	$AnimatedSprite2D.animation = "open"
	$AnimatedSprite2D.play()
	
	$occluder.visible = false
	$hitbox.disabled = true
