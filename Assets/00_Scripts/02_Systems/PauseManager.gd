# PauseManager.gd
# Autoload. Pause is a KEY STACK (not a bool): multiple holders can keep pause.
# Mirrors Sourdough-Starter's Pause facade: Pause.On("UI") / Pause.Off("UI").
extends Node

var priority: int = 30

var _keys: Array[String] = []

func initialize() -> void:
	pass

func on(key: String) -> void:
	if key not in _keys:
		_keys.append(key)
		_apply()

func off(key: String) -> void:
	_keys.erase(key)
	_apply()

func is_paused() -> bool:
	return not _keys.is_empty()

func _apply() -> void:
	get_tree().paused = is_paused()
