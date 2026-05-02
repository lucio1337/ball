extends Node

var udp: PacketPeerUDP
var is_connected: bool = false
var send_timer: float = 0.0
var calibration_x: float = 0.0
var calibration_z: float = 0.0

const SEND_RATE = 1.0 / 60.0

func connect_to_pc(ip: String):
	udp = PacketPeerUDP.new()
	udp.set_dest_address(ip, 7777)
	is_connected = true
	print("Połączono z: ", ip)

func calibrate():
	var accel = Input.get_accelerometer()
	calibration_x = accel.x
	calibration_z = accel.z
	print("Skalibrowano")

func _process(delta):
	if not is_connected:
		return
	
	send_timer += delta
	if send_timer < SEND_RATE:
		return
	send_timer = 0.0
	
	var accel = Input.get_accelerometer()
	var gyro = Input.get_gyroscope()
	
	# Wyślij wszystkie wartości żeby zobaczyć co działa
	# Tymczasowo wysyłamy accel.x i accel.y i accel.z
	var x = accel.x
	var y = -accel.y  # ← minus odwraca oś
	
	var packet = PackedByteArray()
	packet.resize(8)
	packet.encode_float(0, x)
	packet.encode_float(4, y)
	udp.put_packet(packet)
