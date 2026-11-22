extends Node2D
class_name Effect


const LINE_2D = preload("uid://t0ywpkop6qxd")


#@onready var line: Line2D = $Line2D

func word_completed_animation(pos_word: Vector2, destino:Vector2):
	var line = LINE_2D.instantiate() as LineScore
	add_child(line)
	await line.set_line(pos_word,destino)
