# SaveSystem.gd
# Autoload. Newtonsoft-style JSON save to user:// (Godot's persistent data dir).
# Caller omits the .json extension, mirroring Sourdough-Starter's Save facade.
extends Node

const SAVE_DIR := "user://saves/"

var priority: int = 10

func initialize() -> void:
	DirAccess.make_dir_recursive_absolute(SAVE_DIR)

func save_data(file_name: String, data: Dictionary) -> void:
	var path := SAVE_DIR + file_name + ".json"
	var f := FileAccess.open(path, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(data, "\t"))
		f.close()

func load_data(file_name: String) -> Dictionary:
	var path := SAVE_DIR + file_name + ".json"
	if not FileAccess.file_exists(path):
		return {}
	var f := FileAccess.open(path, FileAccess.READ)
	if f:
		var txt := f.get_as_text()
		f.close()
		var parsed = JSON.parse_string(txt)
		if parsed is Dictionary:
			return parsed
	return {}

func delete_data(file_name: String) -> void:
	var path := SAVE_DIR + file_name + ".json"
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)
