# InputManager.gd
# Autoload. Wraps Godot's Input. Use InputMap actions (defined in
# Assets/05_Settings/Input). Mirrors Sourdough-Starter's Controls facade.
extends Node

var priority: int = 40

func initialize() -> void:
	pass

func is_action_pressed(action: String) -> bool:
	return Input.is_action_pressed(action)

func is_action_just_pressed(action: String) -> bool:
	return Input.is_action_just_pressed(action)

func get_axis(negative: String, positive: String) -> float:
	return Input.get_axis(negative, positive)
