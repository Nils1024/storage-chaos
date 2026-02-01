extends Node2D

var button_type = null

func _on_start_pressed() -> void:
	button_type = "start"
	$Fade_transition.show()
	$Fade_transition/fade_timer.start()
	$Fade_transition/AnimationPlayer.play("Fade_in")

func _on_endless_pressed() -> void:
	button_type = "endless"
	$Fade_transition.show()
	$Fade_transition/fade_timer.start()
	$Fade_transition/AnimationPlayer.play("Fade_in")

func _on_quit_pressed() -> void:
	button_type = "quit"
	$Fade_transition.show()
	$Fade_transition/fade_timer.start()
	$Fade_transition/AnimationPlayer.play("Fade_in")

func _on_fade_timer_timeout() -> void:
	if button_type == "start":
		get_tree().change_scene_to_file("res://Scenes/Level Selector.tscn")
	elif button_type == "endless":
		get_tree().change_scene_to_file("res://Scenes/Endless.tscn")
	elif button_type == "quit":
		get_tree().quit()
