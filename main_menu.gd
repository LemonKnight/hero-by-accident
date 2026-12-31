extends CenterContainer


func _ready() -> void:
	$Menu/Quit.grab_focus()


func _on_quit_pressed() -> void:
	get_tree().quit()
