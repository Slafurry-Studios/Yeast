# Localization.gd
# Autoload. Simple key->string table loaded from a JSON file. Mirrors
# Sourdough-Starter's Localize facade.
extends Node

var priority: int = 50

var _table: Dictionary = {}
var _locale: String = "en"

func initialize() -> void:
	load_locale(_locale)

func load_locale(locale: String) -> void:
	_locale = locale
	var path := "res://Assets/01_Objects/Data/Localization/%s.json" % locale
	if not ResourceLoader.exists(path):
		_table = {}
		return
	var f := FileAccess.open(path, FileAccess.READ)
	if f:
		var parsed = JSON.parse_string(f.get_as_text())
		f.close()
		if parsed is Dictionary:
			_table = parsed

func t(key: String) -> String:
	return _table.get(key, key)
