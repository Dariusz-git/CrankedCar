extends Camera2D

func _ready() -> void:
	enabled = true
	top_level = true
	var view_size := get_viewport_rect().size
	limit_left = 0
	limit_top = 0
	limit_right = int(view_size.x)
	limit_bottom = int(view_size.y)
	global_position = view_size * 0.5
	
