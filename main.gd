extends Control


func _input(event):
		drum_input(event)
		xylo_input(event)
		


func _on_kick_pressed() -> void:
	$AudioPlayers/KickPlayer.play()


func _on_snare_pressed() -> void:
	$AudioPlayers/SnarePlayer.play()


func _on_hihat_pressed() -> void:
	$AudioPlayers/HihatPlayer.play()


func _on_fxrise_pressed() -> void:
	$AudioPlayers/FXPlayer.play()

func drum_input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_Q:
				$AudioPlayers/KickPlayer.play()
			KEY_W:
				$AudioPlayers/SnarePlayer.play()
			KEY_E:
				$AudioPlayers/HihatPlayer.play()
			KEY_R:
				$AudioPlayers/FXPlayer.play()

#xylophone

var notes = {
"C1": preload("res://wav/wav/C.wav"), # first C
"C2": preload("res://wav/wav/C END.wav"), # second C 
"D2": preload("res://wav/wav/D2.wav"),
"D": preload("res://wav/wav/D.wav"),
"E": preload("res://wav/wav/E.wav"),
"F": preload("res://wav/wav/F.wav"),
"G": preload("res://wav/wav/G.wav"),
"A": preload("res://wav/wav/A.wav"),
"B": preload("res://wav/wav/B.wav")
}

var xylo_players = []
var current_player = 0

#flashing lights

func flash_button(button):
	var original_color = button.modulate
	button.modulate = Color(1.5, 1.5, 1.5)

	await get_tree().create_timer(0.12).timeout

	button.modulate = original_color

func _on_xylo_c_pressed():
	play_note("C1")
	flash_button($VBoxContainer/GridContainer/XyloC)

func _on_xylo_cend_pressed():
	play_note("C2")
	flash_button($VBoxContainer/GridContainer/XyloCEND)

func _on_xylo_d_pressed():
	play_note("D")
	flash_button($VBoxContainer/GridContainer/XyloD)

func _on_xylo_d__pressed(): # for XyloD'
	play_note("D2")
	flash_button($VBoxContainer/GridContainer/"XyloD'")

func _on_xylo_e_pressed():
	play_note("E")
	flash_button($VBoxContainer/GridContainer/XyloE)

func _on_xylo_f_pressed():
	play_note("F")
	flash_button($VBoxContainer/GridContainer/XyloF)

func _on_xylo_g_pressed():
	play_note("G")
	flash_button($VBoxContainer/GridContainer/XyloG)

func _on_xylo_a_pressed():
	play_note("A")
	flash_button($VBoxContainer/GridContainer/XyloA)

func _on_xylo_b_pressed():
	play_note("B")
	flash_button($VBoxContainer/GridContainer/XyloB)

func _ready():
	xylo_players = [
		$AudioPlayers/XyloPlayers/P1,
		$AudioPlayers/XyloPlayers/P2,
		$AudioPlayers/XyloPlayers/P3
	]

func play_note(note):
	var player = xylo_players[current_player]
	
	player.stream = notes[note]
	player.play()
	
	current_player = (current_player + 1) % xylo_players.size()
	
#giving the xylophone notes assigned keyboard chars
	
func xylo_input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_T: play_note("C1")
			KEY_Y: play_note("D")
			KEY_U: play_note("E")
			KEY_I: play_note("F")
			KEY_O: play_note("G")
			KEY_P: play_note("A")
			KEY_BRACKETLEFT: play_note("B")
			KEY_BRACKETRIGHT: play_note("C2")

#volume and live slider

func _on_volume_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), value)

	var percent = int((value + 40) / 40.0 * 100)
	$VBoxContainer/VolumeLabel.text = "Volume: " + str(percent) + "%"
	
# melody making

var melody = [
	"G", "B", "A", "A",
	"B", "A", "A",
	"G", "B", "A", "A", "G", "G", "G", "B", "B", "A",
	"B", "A", "A",
	"G", "B", "D2", "D2", "B", "B", "A", "A", "B", "A"
]

func play_melody():
	for note in melody:
		play_note(note)
		await get_tree().create_timer(0.35).timeout
		
func _on_play_melody_pressed():
	play_melody()
