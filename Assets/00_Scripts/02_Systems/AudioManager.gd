# AudioManager.gd
# Autoload. Wraps an AudioStreamPlayer for SFX + music. Linear -> dB via
# Mathf (Godot: linear_to_db). Mirrors Sourdough-Starter's Audio facade.
extends Node

var priority: int = 20

var _music_player: AudioStreamPlayer
var _sfx_pool: Array[AudioStreamPlayer] = []

func initialize() -> void:
	# Ensure Music and SFX buses exist (create if missing).
	if AudioServer.get_bus_index("Music") < 0:
		AudioServer.add_bus()
		AudioServer.set_bus_name(AudioServer.bus_count - 1, "Music")
	if AudioServer.get_bus_index("SFX") < 0:
		AudioServer.add_bus()
		AudioServer.set_bus_name(AudioServer.bus_count - 1, "SFX")
	_music_player = AudioStreamPlayer.new()
	_music_player.bus = "Music"
	add_child(_music_player)

func play_music(stream: AudioStream, volume_linear: float = 1.0) -> void:
	_music_player.stream = stream
	_music_player.volume_db = linear_to_db(volume_linear)
	_music_player.play()

func stop_music() -> void:
	_music_player.stop()

func set_master_volume(linear: float) -> void:
	var idx := AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(idx, linear_to_db(clamp(linear, 0.0001, 1.0)))

func set_music_volume(linear: float) -> void:
	var idx := AudioServer.get_bus_index("Music")
	if idx >= 0:
		AudioServer.set_bus_volume_db(idx, linear_to_db(clamp(linear, 0.0001, 1.0)))

func set_sfx_volume(linear: float) -> void:
	var idx := AudioServer.get_bus_index("SFX")
	if idx >= 0:
		AudioServer.set_bus_volume_db(idx, linear_to_db(clamp(linear, 0.0001, 1.0)))

func play_sfx(stream: AudioStream, volume_linear: float = 1.0) -> void:
	var p := AudioStreamPlayer.new()
	p.stream = stream
	p.volume_db = linear_to_db(volume_linear)
	p.bus = "SFX"
	add_child(p)
	p.play()
	p.finished.connect(func(): p.queue_free())
