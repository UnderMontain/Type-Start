extends Node


const SOUND_TYPEWRITE = preload("uid://ckiau8e1gjlls")
const WRONG = preload("uid://t4sfkqv2n46d")
const COMPLETE = preload("uid://bvff3dvnd8s1p")

const POOL_SIZE := 8

var players: Array[AudioStreamPlayer] = []
var next_player := 0

func _ready():
	for i in POOL_SIZE:
		var player := AudioStreamPlayer.new()
		player.bus = "Master"
		add_child(player)
		players.append(player)

func _play_sfx(stream: AudioStream):
	var player := players[next_player]

	player.stream = stream
	player.play()
	player.pitch_scale = randf_range(0.97, 1.03)
	next_player = (next_player + 1) % players.size()

func play_type():
	_play_sfx(SOUND_TYPEWRITE)

func play_wrong():
	_play_sfx(WRONG)

func play_complete():
	_play_sfx(COMPLETE)
