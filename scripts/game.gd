extends Node2D


func _on_ball_spawn_timer_timeout() -> void:
	$Ball.spawn_ball()
