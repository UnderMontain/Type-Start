extends Control
class_name MainMenu

@onready var word_ui_start: WordUI = $VBoxContainer/WordUI
@onready var h_box_container: HBoxContainer = $HBoxContainer
@onready var h_box_container_2: HBoxContainer = $HBoxContainer2

func _ready() -> void:
	word_ui_start.set_word("start")
	_animation_title()

func _process(delta: float) -> void:
	_animation_title()
	
func _animation_title():
	var tween = create_tween()

# 1. Parpadeo tipo mala señal (varios toggles rápidos de visibilidad/alpha)
	for i in range(5):
		var alpha = randf_range(0.2, 1.0)
		tween.tween_property(h_box_container, "modulate:a", alpha, 0.04)
	tween.tween_property(h_box_container, "modulate:a", 1.0, 0.03)
	var pos_original = h_box_container.position
	for i in range(4):
		var offset = Vector2(randf_range(-4, 4), randf_range(-2, 2))
		tween.tween_property(h_box_container, "position", pos_original + offset, 0.03)
	tween.tween_property(h_box_container, "position", pos_original, 0.03)

func process_character(character:String):
	var result = word_ui_start.check_character(character)
	
	match result:
		WordUI.Result.CORRECT:
			SoundManager.play_type()
		WordUI.Result.COMPLETED:
			SoundManager.play_type()
			SoundManager.play_complete()
			GameManager.play_game()
		WordUI.Result.WRONG:
			word_ui_start.failed()

func close_animation():
	var tween = create_tween()
	tween.tween_property(self,"position:x",position.x + size.x ,0.30)
	await tween.finished
	hide()

func open_animation():
	show()
	word_ui_start.clear_letter()
	var tween = create_tween()
	tween.tween_property(self,"position:x",position.x - size.x,0.30)
	await tween.finished

func update_highscore(score: int):
	var digit: int = 0
	var score_text: String = "%06d" % score
	for l in h_box_container_2.get_children():
		l.text = score_text[digit]
		digit += 1
