extends StaticBody2D

var window_height : int
var paddle_height : int
const PADDLE_SPEED = 500


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	window_height = get_viewport_rect().size.y # 648
	paddle_height = $ColorRect.size.y # 100


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# if either movement key is pressed, modify the y-value of the paddle by the
	# PADDLE_SPEED (with delta accounted for).
	if Input.is_action_pressed("up"):
		position.y -= PADDLE_SPEED * delta
	if Input.is_action_pressed("down"):
		position.y += PADDLE_SPEED * delta
		
	# if the position of the paddle is outside of the window, clamp the paddle to the window
	position.y = clamp(position.y, -274, 274) 
