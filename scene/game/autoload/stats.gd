extends Node

const SAVE_PATH:= "user://stats.tres"
var data: StatsData = StatsData.new()

func _ready() -> void:
	pass
	#load_stats()

func load_stats():
	if ResourceLoader.exists(SAVE_PATH):
		data = ResourceLoader.load(SAVE_PATH)

func save_stats():
	ResourceSaver.save(data,SAVE_PATH)
