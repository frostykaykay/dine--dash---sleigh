extends Node2D

var tween: Tween

#hover effect variables:
@export var hover_scale: Vector2 = Vector2(0.42, 0.42)
@export var bounce_time: float = 0.35

@onready var hat = $christmas_hat/hat_sprite
var hat_start_scale: Vector2

@onready var maxter = $max_face/max_sprite
var max_start_scale: Vector2

@onready var quack = $diner_area/AudioStreamPlayer

@onready var music_open = $diner_area/open_music

@onready var alex: Area2D = $alex_area/alex_d

@onready var areay: Area2D = $diner_area/areayes

func _ready() -> void:
	hat_start_scale = hat.scale
	max_start_scale = maxter.scale
	music_open.play()
	alex.visible = false
	


func _reset_tween() -> void:
	if tween != null:
		tween.kill()
	tween = create_tween()


func _on_christmas_hat_mouse_entered() -> void:
	_reset_tween()
	tween.tween_property(hat, "scale", hover_scale, bounce_time)



func _on_christmas_hat_mouse_exited() -> void:
	_reset_tween()
	tween.tween_property(hat, "scale", hat_start_scale, bounce_time)


func _on_max_face_mouse_entered() -> void:
	_reset_tween()
	tween.tween_property(maxter, "scale", hover_scale, bounce_time)


func _on_max_face_mouse_exited() -> void:
	_reset_tween()
	tween.tween_property(maxter, "scale", max_start_scale, bounce_time)


func _on_max_face_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		maxter.visible = false


func _on_diner_area_mouse_entered() -> void:
	_reset_tween()
	if not quack.playing:
		quack.play()


func _on_diner_area_mouse_exited() -> void:
	_reset_tween()
	quack.stop()
