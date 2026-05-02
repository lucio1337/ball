extends Control

@onready var ip_field = $VBoxContainer/IPField
@onready var connect_btn = $VBoxContainer/ConnectButton
@onready var calibrate_btn = $VBoxContainer/CalibrateButton
@onready var status_label = $VBoxContainer/StatusLabel

func _ready():
	calibrate_btn.visible = false

func _on_connect_button_pressed():
	var ip = ip_field.text.strip_edges()
	if ip.is_valid_ip_address():
		NetworkClient.connect_to_pc(ip)
		status_label.text = "✅ Połączono!\nPołóż telefon płasko\ni naciśnij Kalibruj."
		status_label.modulate = Color.GREEN
		calibrate_btn.visible = true
		connect_btn.disabled = true
		ip_field.editable = false
	else:
		status_label.text = "❌ Nieprawidłowy adres IP!\nSprawdź i spróbuj ponownie."
		status_label.modulate = Color.RED

func _on_calibrate_button_pressed():
	NetworkClient.calibrate()
	status_label.text = "✅ Skalibrowano!\nPrzechylaj telefon\naby sterować kulką."
	status_label.modulate = Color.GREEN
