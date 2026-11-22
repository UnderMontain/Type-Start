extends Control
class_name WordUI

const LETTER_UI = preload("uid://bimpfba3h0hyb")
enum Result {
	CORRECT,
	WRONG,
	COMPLETED
}

@onready var shader_material := material as ShaderMaterial

@export var movement_enable: bool = true

@export var h_box_container: HBoxContainer
@export var letters: Array[LetterUI]
var word: String
var progress: int


func _process(delta: float) -> void:
	if movement_enable:
		position.y += 90 * delta

func set_word(_word:String):
	word = _word
	for c in word:
		var letter: LetterUI = LETTER_UI.instantiate()
		h_box_container.add_child(letter)
		letter.text = c
		letters.append(letter)
	progress = 0
	h_box_container.queue_sort()

func check_character(character: String) -> Result:
	var result: Result
	if character == word[progress]:
		letters[progress].correct_animation()
		progress += 1
		if word.length() == progress:
			result = Result.COMPLETED
			progress = 0
			print("Completed")
			return result
		result = Result.CORRECT
		print("Correct")
		return result
	else:
		print("error")
		result = Result.WRONG
		return result

func failed():
	await letters[progress].wrong_animation()
	progress = 0
	clear_letter()

func clear_letter():
	for c in letters:
		c.reset()

func animate_completed() -> void:
	var tween = create_tween()

	for i in range(5):
		var alpha = randf_range(0.2, 1.0)
		tween.tween_property(h_box_container, "modulate:a", alpha, 0.04)
	tween.tween_property(h_box_container, "modulate:a", 1.0, 0.03)

	var pos_original = h_box_container.position
	for i in range(4):
		var offset = Vector2(randf_range(-4, 4), randf_range(-2, 2))
		tween.tween_property(h_box_container, "position", pos_original + offset, 0.03)
	tween.tween_property(h_box_container, "position", pos_original, 0.03)

	tween.set_parallel(true)
	tween.tween_property(h_box_container, "scale:y", 0.02, 0.25).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tween.tween_property(h_box_container, "modulate:a", 0.0, 0.25).set_delay(0.05)
	tween.set_parallel(false)

	await tween.finished
	queue_free()
