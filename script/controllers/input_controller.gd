extends Node
class_name InputController

var main_menu: MainMenu
var word_containter: WordContainer
var is_menu_open: bool = true

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed() and not event.is_echo():
		var text = event.as_text().to_lower()
		if text.length() <= 1:
			if is_menu_open: main_menu.process_character(text)
			else: word_containter.process_character(text)
