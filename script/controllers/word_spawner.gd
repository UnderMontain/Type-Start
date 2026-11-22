extends Node
class_name WordSpawner

const EASY_WORD = preload("uid://ck43vw8p283na")
const MEDIUM_WORD = preload("uid://bhhnlkluxtqja")
const HARD_WORD = preload("uid://2iagh4le3dcn")

@export var time_spawn: Timer


var word_container: WordContainer
var current_wordDB: WordDataBase
var count_word: int
var current_difficult: int

func _start():
	time_spawn.start(1.5)
	current_wordDB = EASY_WORD
	count_word = 0

func _stop():
	time_spawn.stop()

func _on_timer_timeout() -> void:
	if !current_wordDB.words.is_empty():
		count_word += 1
		if count_word == 40:
			current_wordDB = HARD_WORD
		if count_word == 20:
			current_wordDB = MEDIUM_WORD
		var random_word: String = current_wordDB.words.pick_random()
		word_container.spawn_word(random_word)
