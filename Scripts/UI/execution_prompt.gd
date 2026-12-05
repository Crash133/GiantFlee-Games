class_name ExecutePrompt
extends Sprite3D

@export var fade_time: float = 0.12

var _enemy: Enemy
var _shown := false
var _tween: Tween

func _ready() -> void:
	_enemy = get_parent() as Enemy
	billboard = BaseMaterial3D.BILLBOARD_ENABLED
	no_depth_test = true
	modulate.a = 0.0
	visible = false
	set_process(_enemy != null)

func _process(_delta: float) -> void:
	var want := _enemy.is_executable()
	if want == _shown:
		return
	_shown = want
	_fade(1.0 if want else 0.0)

func _fade(target_alpha: float) -> void:
	if _tween != null:
		_tween.kill()
	if target_alpha > 0.0:
		visible = true
	_tween = create_tween()
	_tween.tween_property(self, "modulate:a", target_alpha, fade_time)
	if target_alpha <= 0.0:
		_tween.tween_callback(func(): visible = false)
