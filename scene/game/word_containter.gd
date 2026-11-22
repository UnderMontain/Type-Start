extends Control
class_name WordContainer

const WORD_UI = preload("uid://dl2u7feqkq2x7")

var words: Array[WordUI]
var current_word: WordUI

var accepting_input: bool = true

signal letter_wrong()
signal letter_corrected()
signal word_missed()
signal word_completed(letters: int, position:Vector2)

func _process(delta: float) -> void:
	if current_word == null:
		return
	if current_word.position.y >= (size.y - current_word.h_box_container.size.y):
		words.erase(current_word)
		word_missed.emit(current_word)
		current_word.queue_free()
		GameManager.game_over()


func spawn_word(word_txt: String):
	var word = WORD_UI.instantiate() as WordUI
	word.set_word(word_txt)
	word.position.y = -word.size.y
	add_child(word)
	
	await get_tree().process_frame
	
	word.position.x =randf_range(0+word.h_box_container.size.x, size.x - word.h_box_container.size.x)
	words.append(word)
	if !current_word: next_word()


func process_character(character: String):
	if !accepting_input or !current_word:
		return
	
	var result = current_word.check_character(character)
	if result == WordUI.Result.WRONG: 
		accepting_input = false
		letter_wrong.emit()
		SoundManager.play_wrong()
		await current_word.failed()
		accepting_input = true
	if result == WordUI.Result.CORRECT:
		letter_corrected.emit()
		SoundManager.play_type()
	if result == WordUI.Result.COMPLETED:
		SoundManager.play_type()
		SoundManager.play_complete()
		word_completed.emit(current_word.word.length(), current_word.global_position + current_word.h_box_container.size * 0.5)
		print(current_word.global_position, " ", current_word.size)
		words.erase(current_word)
		current_word.animate_completed()
		current_word = null
		next_word()

func next_word():
	if words.is_empty() or current_word:
		return
	
	current_word = words.pop_front()

func reset():
	for w in words:
		w.queue_free()
	words.clear()
	accepting_input = true
	current_word = null
