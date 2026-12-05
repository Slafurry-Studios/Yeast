# LoadingSystem.gd
# Autoload singleton. Boots all cross-scene systems in priority order, then
# loads the main menu scene. Mirrors Sourdough-Starter's LoadingSystem.
extends Node

const MAIN_MENU_SCENE := "res://Assets/04_Scenes/01_MainMenuScene.tscn"

var _systems: Array[Node] = []
var _ready_systems: int = 0

func _ready() -> void:
	# Systems register themselves via register(). Kick off boot after one frame
	# so all autoloads have finished _ready.
	call_deferred("_boot")

func register(system: Node) -> void:
	if system not in _systems:
		_systems.append(system)

func _boot() -> void:
	# Sort by priority (lower first) if the system exposes `priority`.
	_systems.sort_custom(func(a, b):
		var pa = a.get("priority") if a.get("priority") != null else 100
		var pb = b.get("priority") if b.get("priority") != null else 100
		return pa < pb
	)
	for s in _systems:
		if s.has_method("initialize"):
			s.initialize()
	# Give systems one frame to finish async init, then load the menu.
	await get_tree().process_frame
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)
