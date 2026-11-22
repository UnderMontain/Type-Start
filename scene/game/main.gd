extends Node
class_name Main

@export var word_containter: Control
@export var input_controller: InputController 
@export var word_spawner: WordSpawner 
@export var main_menu: MainMenu
@export var hud: Hud
@export var effect: Effect 

func _enter_tree() -> void:
	input_controller.word_containter = word_containter
	input_controller.main_menu = main_menu
	word_spawner.word_container = word_containter

func _ready() -> void:
	GameManager.set_dependency(word_containter,word_spawner,hud,main_menu,input_controller,effect)
	
