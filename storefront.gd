extends Node2D
var tween: Tween

#hover effect variables:
@export var hover_scale: Vector2 = Vector2(1.15, 1.15)
@export var bounce_time: float = 0.35

#variables for play sign:
@onready var play_sprite: Sprite2D = $play_sign/sprite_play
@onready var play_light: Sprite2D = $play_sign/sprite_play_light
@onready var glow_play: Sprite2D = $play_sign/play_glow
@export var play_light_image: Texture2D
@export var play_normal_image: Texture2D
var play_light_start_scale: Vector2
var play_start_scale: Vector2

#variables for context sign:
@onready var context_sprite: Sprite2D = $context_sign/sprite_context
@onready var context_light: Sprite2D = $context_sign/sprite_context_light
@onready var glow_context: Sprite2D = $context_sign/context_glow
@export var context_light_image: Texture2D
var context_light_start_scale: Vector2
var context_start_scale: Vector2


#variables for bens:
@onready var bens_sprite = $bens/sprite_bens

@onready var music_open = $opennn/open_music

@onready var sheet_context: Sprite2D = $Area2D/context_sheet
@onready var tack_thumb: Sprite2D = $Area2D/thumb_tack

@onready var egg_1: Sprite2D = $easter_egg/egg

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	music_open.play()
	play_start_scale = play_sprite.scale
	play_light_start_scale = play_light.scale
	play_light.modulate.a = 0.0
	glow_play.visible = false
	context_start_scale = context_sprite.scale
	context_light_start_scale = context_light.scale
	context_light.modulate.a = 0.0
	glow_context.visible = false
	sheet_context.visible = false
	tack_thumb.visible = false
	egg_1.visible = false
	
	
#play hover effect mouse entered
func _on_play_sign_mouse_entered() -> void:
	reset_tween()
	tween.set_parallel(true)
	if play_light_image != null:
		play_light.texture = play_light_image
	tween.tween_property(play_sprite, "scale", play_start_scale * 1.15, bounce_time)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(play_light, "scale", play_light_start_scale * 1.15, bounce_time)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(play_light, "modulate:a", 1.0, 0.15)
	glow_play.visible = true
	play_sprite.visible = false

#play hover effect mouse exited
func _on_play_sign_mouse_exited() -> void:
	reset_tween()
	tween.set_parallel(true)
	tween.tween_property(play_sprite, "scale", play_start_scale, bounce_time)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(play_light, "scale", play_light_start_scale, bounce_time)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(play_light, "modulate:a", 0.0, 0.15)
	glow_play.visible = false
	play_sprite.visible = true
	
	
#	context hover effct mouse entered
func _on_context_sign_mouse_entered() -> void:
	reset_tween()
	tween.set_parallel(true)
	if context_light_image != null:
		context_light.texture = context_light_image
	tween.tween_property(context_sprite, "scale", context_start_scale * 1.15, bounce_time)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(context_light, "scale", context_light_start_scale * 1.15, bounce_time)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(context_light, "modulate:a", 1.0, 0.15)
	glow_context.visible = true
	context_sprite.visible = false

#context hover effect mouse exited
func _on_context_sign_mouse_exited() -> void:
	reset_tween()
	tween.set_parallel(true)
	tween.tween_property(context_sprite, "scale", context_start_scale, bounce_time)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(context_light, "scale", context_light_start_scale, bounce_time)\
		.set_trans(Tween.TRANS_BACK)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(context_light, "modulate:a", 0.0, 0.15)
	glow_context.visible = false
	context_sprite.visible = true

#bens hover effect mouse entered
func _on_bens_mouse_entered() -> void:
	reset_tween()
	tween.tween_property(bens_sprite, "scale", hover_scale, bounce_time)

#bens hover effect mouse exited
func _on_bens_mouse_exited() -> void:
	reset_tween()
	tween.tween_property(bens_sprite, "scale", play_start_scale, bounce_time)

func reset_tween():
	if tween != null:
		tween.kill()
	tween = create_tween()
	
func _on_play_sign_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		get_tree().change_scene_to_file("res://diner.tscn")


func _on_context_sign_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		sheet_context.visible = true
		tack_thumb.visible = true


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		sheet_context.visible = false
		tack_thumb.visible = false


func _on_bens_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		egg_1.visible = true


func _on_easter_egg_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		egg_1.visible = false
