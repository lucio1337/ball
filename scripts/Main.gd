extends Node3D

@onready var status_label = $UI/VBoxContainer/StatusLabel
@onready var ip_label = $UI/VBoxContainer/IPLabel

func _ready():
	# Wykryj czy jesteśmy na telefonie
	if OS.get_name() == "Android" or OS.get_name() == "iOS":
		get_tree().change_scene_to_file("res://scenes/Controller.tscn")
		return
	
	ip_label.text = "IP komputera: " + _get_local_ip()

func _process(delta):
	if NetworkServer.is_phone_connected:
		status_label.text = "✅ Telefon podłączony"
		status_label.modulate = Color.GREEN
	else:
		status_label.text = "📱 Czekam na telefon..."
		status_label.modulate = Color.WHITE

func _get_local_ip() -> String:
	for addr in IP.get_local_addresses():
		if addr.begins_with("192.168.") or addr.begins_with("10."):
			return addr
	return "brak"
