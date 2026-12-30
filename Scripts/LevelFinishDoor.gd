extends Area2D
 
@export var next_scene: PackedScene
@export var ending_video: VideoStream
var triggered := false
const VIDEO_SCREEN = preload("res://Scenes/Prefabs/LevelEndVideo.tscn") 
 
func _on_body_entered(body: Node2D) -> void:
	if triggered or not body.is_in_group("Player"):
		return
	triggered = true
	set_deferred("monitoring", false)
	get_tree().call_group("Player", "death_tween")
	AudioManager.level_complete_sfx.play() 
	if ending_video == null:
		if next_scene != null:
			SceneTransition.load_scene(next_scene)
		return
	var video_screen = VIDEO_SCREEN.instantiate()
	get_tree().root.add_child(video_screen)
	video_screen.play_video(ending_video, next_scene)
