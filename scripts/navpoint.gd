extends Node2D

class_name NavPoint

enum NavpointType {ROOM_NAVPOINT, PATH_NAVPOINT}
enum LookDirection {UP, DOWN, LEFT, RIGHT}

@export var type: NavpointType = NavpointType.ROOM_NAVPOINT
@export var idling_chance: float = 0.0
@export var look_dir: LookDirection = LookDirection.DOWN
@export var wait_time: float = 2.0
@export var skip_chance: float = 0.0

func _ready():
	add_to_group("entities")
