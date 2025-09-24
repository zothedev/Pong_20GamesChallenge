extends StaticBody2D

var win_height : int
var paddle_height : int

func _ready() -> void:
	win_height = get_viewport_rect().size.y
	paddle_height = 	$ColorRect.get_size().y
	
func _process(delta: float) -> void:
	if Input.is_action_pressed("up"):
		position.y -= get_parent().PADDLE_SPEED * delta
	elif Input.is_action_pressed("down"):
		position.y += get_parent().PADDLE_SPEED * delta
		
	# limit paddle movement to window
	position.y = clamp(position.y, paddle_height / 2, win_height - paddle_height / 2)
