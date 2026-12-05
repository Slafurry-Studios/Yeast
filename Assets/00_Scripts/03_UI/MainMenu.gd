# MainMenu.gd
# Main menu screen: Play / About / Settings / Exit. Mirrors MainMenuUI.cs.
extends MenuScreen

@export var gameplay_scene_path: String = ""

func _ready() -> void:
	super._ready()
	if has_node("CanvasGroup/Play"):
		$CanvasGroup/Play.pressed.connect(_on_play)
	if has_node("CanvasGroup/About"):
		$CanvasGroup/About.pressed.connect(_on_about)
	if has_node("CanvasGroup/Settings"):
		$CanvasGroup/Settings.pressed.connect(_on_settings)
	if has_node("CanvasGroup/Exit"):
		$CanvasGroup/Exit.pressed.connect(_on_exit)
	if has_node("AboutPanel/AboutClose"):
		$AboutPanel/AboutClose.pressed.connect(func(): $AboutPanel.visible = false)
	if has_node("SettingsPanel/SettingsClose"):
		$SettingsPanel/SettingsClose.pressed.connect(func(): $SettingsPanel.visible = false)
	if has_node("SettingsPanel/MasterSlider"):
		$SettingsPanel/MasterSlider.value_changed.connect(func(v): AudioManager.set_master_volume(v))
	if has_node("SettingsPanel/MusicSlider"):
		$SettingsPanel/MusicSlider.value_changed.connect(func(v): AudioManager.set_music_volume(v))
	if has_node("SettingsPanel/SfxSlider"):
		$SettingsPanel/SfxSlider.value_changed.connect(func(v): AudioManager.set_sfx_volume(v))

func _on_play() -> void:
	if gameplay_scene_path != "":
		SceneSystem.load_scene(gameplay_scene_path)

func _on_about() -> void:
	if has_node("AboutPanel"):
		$AboutPanel.visible = true

func _on_settings() -> void:
	if has_node("SettingsPanel"):
		$SettingsPanel.visible = true

func _on_exit() -> void:
	get_tree().quit()
