extends Line2D
class_name LineScore

func set_line(from, to):
	width = 4
	add_point(from,0)
	add_point(from,1)
	var tween = create_tween()
	tween.tween_method(_update_line,from,to,0.3)
	
	var tail_tween := create_tween()
	tail_tween.tween_interval(0.05) # Retraso
	tail_tween.tween_method(_update_tail, from, to, 0.5)
	
	await tail_tween.finished

func _update_line(pos):
	set_point_position(1,pos)
	print("update", pos)

func _update_tail(pos):
	set_point_position(0,pos)
	print("update", pos)
