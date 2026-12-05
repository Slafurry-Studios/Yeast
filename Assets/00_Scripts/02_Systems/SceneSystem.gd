# SceneSystem.gd
# Autoload. Scene loading by SceneReference-like path. No hardcoded scene-name
# strings in gameplay code — pass the asset path. Mirrors SceneSystem facade.
extends Node

var priority: int = 60

func initialize() -> void:
	pass

func load_scene(path: String) -> void:
	get_tree().change_scene_to_file(path)

func load_scene_async(path: String) -> void:
	ResourceLoader.load_threaded_request(path)

func get_loaded_progress(path: String) -> float:
	var progress := []
	var status := ResourceLoader.load_threaded_get_status(path, progress)
	if status == ResourceLoader.THREAD_LOAD_LOADED:
		return 1.0
	if progress.size() > 0:
		return progress[0]
	return 0.0
