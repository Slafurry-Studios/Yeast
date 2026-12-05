# Gameplay.gd
# Minimal gameplay scene controller: Back button returns to main menu.
extends Control

func _ready() -> void:
	if has_node("Back"):
		$Back.pressed.connect(func():
			SceneSystem.load_scene("res://Assets/04_Scenes/01_MainMenuScene.tscn")
		)
