extends Control
class_name Hud

@onready var score_ui: Label = $Score
var old_score: int = 0
var score: int = 0

func _ready() -> void:
	print(position.x)
	position.x = - size.x
	print(position.x)

func close_animation():
	var tween = create_tween()
	tween.tween_property(self,"position:x",position.x - size.x,0.30)

func open_animation():
	var tween = create_tween()
	tween.tween_property(self,"position:x",position.x + size.x,0.30)

func animate_score_to(new_score:int):
	old_score = score
	score = new_score
	var tween := create_tween()
	tween.tween_method(_update_score_label, old_score, score, 0.2)
	
func _update_score_label(value: int):
	score_ui.text = "%06d" % value
