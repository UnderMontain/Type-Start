extends Label
class_name LetterUI


func _ready() -> void:
	await get_tree().process_frame
	pivot_offset = size/2


func correct_animation():
	var start_position = position
	var tween = create_tween()
	label_settings.font_color = Color("5fff8f")
	tween.tween_property(self,"position",position+Vector2.UP*10,0.15)
	tween.tween_property(self,"position",start_position,0.1)

func wrong_animation():
	var tween = create_tween()
	label_settings.font_color = Color("ff4d4d")
	tween.tween_property(self,"rotation",deg_to_rad(20),0.2)
	tween.tween_property(self,"rotation",deg_to_rad(-20),0.2)
	tween.tween_property(self,"rotation",deg_to_rad(0),0.2)
	await tween.finished
	

func reset():
	label_settings.font_color = Color("2e5c3a")
