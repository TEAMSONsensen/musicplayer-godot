extends Node

var status

func _ready():
	$Label.text = ("Click [START] to play")
	
	
	
func playPause():
	if status == ("pause"):
		$Label.text = ("PLAYING")
		$Label.modulate = Color.LIGHT_GREEN
		$AudioStreamPlayer.stream_paused = false
		status = ("playing")
	elif status == ("playing")||("started"):
		$Label.text = ("PAUSED")
		$Label.modulate = Color.WEB_GRAY
		$AudioStreamPlayer.stream_paused = true
		status = ("pause")
	else:
		$Label.text = ("PAUSED")
		$Label.modulate = Color.WEB_GRAY
		$AudioStreamPlayer.stream_paused = true
		status = ("pause")
		

func _input(event):
	if $Start.button_pressed:
		$Label.text = ("PLAYING")
		$Label.modulate = Color.LIGHT_GREEN
		$AudioStreamPlayer.playing = true
		status = ("started")
		
	if event.is_action_pressed("play&pause"):
		playPause()
		
	if $PlayPause.button_pressed:
		playPause()
		
