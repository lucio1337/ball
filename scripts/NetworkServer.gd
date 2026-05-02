extends Node

var udp: PacketPeerUDP
var is_phone_connected: bool = false
var connection_timeout: float = 0.0
const PORT = 7777
const TIMEOUT = 2.0

func _ready():
	if OS.get_name() == "Android" or OS.get_name() == "iOS":
		return
	
	udp = PacketPeerUDP.new()
	var err = udp.bind(PORT)
	if err == OK:
		print("UDP nasłuchuje na porcie ", PORT)
	else:
		print("Błąd UDP: ", err)

func _process(delta):
	if udp == null:
		return
	
	if is_phone_connected:
		connection_timeout += delta
		if connection_timeout > TIMEOUT:
			is_phone_connected = false
			print("Telefon rozłączony")
	
	while udp.get_available_packet_count() > 0:
		var packet = udp.get_packet()
		if packet.size() >= 8:
			var x = packet.decode_float(0)
			var y = packet.decode_float(4)  # zawsze wypisuj
			InputManager.tilt_x = x
			InputManager.tilt_y = y
			is_phone_connected = true
			connection_timeout = 0.0
