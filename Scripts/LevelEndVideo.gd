extends CanvasLayer
 
@onready var video_player: VideoStreamPlayer = $Control/VideoStreamPlayer 
var next_scene: PackedScene
var finished_once := false
 
func _ready() -> void:
	video_player.finished.connect(_on_video_finished)
 
func play_video(video: VideoStream, target_scene: PackedScene) -> void:
	next_scene = target_scene
	video_player.stream = video
	video_player.play()
 
func _on_video_finished() -> void:
	if finished_once:
		return
	finished_once = true
	video_player.stop()
	queue_free()
	if next_scene != null:
		SceneTransition.load_scene(next_scene)
	else:
		push_warning("Sonraki bölüm atanmadı.")
