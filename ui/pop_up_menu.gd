extends Panel
signal show_main_view()


func _on_play_pressed() -> void:
	emit_signal("show_main_view")
