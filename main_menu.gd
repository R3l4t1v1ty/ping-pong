extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CC/Settings/Fullscreen.button_pressed = true if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN else false
	$CC/Settings/Volume/MainVolSlider.value = db_to_linear(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Music")))
	$CC/Settings/SFX/SFXVolSlider.value = db_to_linear(AudioServer.get_bus_volume_db(AudioServer.get_bus_index("SFX")))
	$CC/Play/HumanEnemy.button_pressed = not Global.enemy_robot
	if $CC/Play/HumanEnemy.button_pressed:
		$CC/Play/HumanEnemy.text = "Human Enemy"
	else:
		$CC/Play/HumanEnemy.text = "Robot Enemy" 
	$CC/Play/Level/Bot.value = Global.robot_level
	$CC/Play/Speed/Ball.value = Global.ball_speed
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_btn_pressed() -> void:
	$CC/Main.visible = false
	$CC/Play.visible = true


func _on_settings_btn_pressed() -> void:
	$CC/Main.visible = false
	$CC/Settings.visible = true


func _on_about_btn_pressed() -> void:
	$CC/Main.visible = false
	$CC/About.visible = true


func _on_quit_btn_pressed() -> void:
	get_tree().quit()


func _on_back_pressed() -> void:
	$CC/Main.visible = true
	$CC/About.visible = false
	$CC/Settings.visible = false
	$CC/Play.visible = false


func _on_fullscreen_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MAXIMIZED)

func _on_main_vol_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("Music"),value)


func _on_sfx_vol_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_linear(AudioServer.get_bus_index("SFX"),value)


func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://field.tscn")


func _on_human_enemy_toggled(toggled_on: bool) -> void:
	Global.enemy_robot = not toggled_on
	if $CC/Play/HumanEnemy.button_pressed:
		$CC/Play/HumanEnemy.text = "Human Enemy"
	else:
		$CC/Play/HumanEnemy.text = "Robot Enemy" 
		


func _on_bot_value_changed(value: float) -> void:
	Global.robot_level = int(value)


func _on_ball_value_changed(value: float) -> void:
	Global.ball_speed = int(value)
