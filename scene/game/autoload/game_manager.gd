extends Node

var score: int = 0
var highscore = 0

var word_container: WordContainer
var word_spawner: WordSpawner
var main_menu: MainMenu
var input_controller: InputController
var hud: Hud
var effect: Effect

func set_dependency(_wc: WordContainer, _ws: WordSpawner, h: Hud, mm: MainMenu,ic: InputController, ef:Effect):
	word_container = _wc
	word_spawner = _ws
	hud = h
	main_menu = mm
	input_controller = ic
	effect = ef
	
	word_container.word_completed.connect(_on_add_point)

func play_game():
	main_menu.close_animation()
	hud.open_animation()
	word_spawner._start()
	score = 0
	hud.animate_score_to(score)
	input_controller.is_menu_open = false

func game_over():
	word_spawner._stop()
	word_container.reset()
	main_menu.update_highscore(highscore)
	main_menu.open_animation()
	hud.close_animation()
	input_controller.is_menu_open = true
	

func _on_add_point(point: int,position:Vector2):
	score += point
	if score > highscore:
		highscore = score
	#await effect.word_completed_animation(position,hud.score_ui.global_position + hud.score_ui.size * 0.5)
	hud.animate_score_to(score)
