# MenuScreen.gd
# Base class for menu panels. Uses CanvasGroup fades. Mirrors MenuScreen base.
class_name MenuScreen
extends Control

@export var fade_duration: float = 0.25

var _canvas_group: CanvasGroup

func _ready() -> void:
	# Wrap content in a CanvasGroup for fading if not already.
	if not has_node("CanvasGroup"):
		_canvas_group = CanvasGroup.new()
		_canvas_group.name = "CanvasGroup"
		# move all children into it
		var children := get_children()
		for c in children:
			remove_child(c)
			_canvas_group.add_child(c)
		add_child(_canvas_group)
	else:
		_canvas_group = $CanvasGroup

func show_screen() -> void:
	visible = true
	if _canvas_group:
		_canvas_group.modulate.a = 0.0
		var tw := create_tween()
		tw.tween_property(_canvas_group, "modulate:a", 1.0, fade_duration)

func hide_screen() -> void:
	if _canvas_group:
		var tw := create_tween()
		tw.tween_property(_canvas_group, "modulate:a", 0.0, fade_duration)
		tw.tween_callback(func(): visible = false)
	else:
		visible = false
