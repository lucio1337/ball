extends Node

var tilt_x: float = 0.0
var tilt_y: float = 0.0
var smooth_x: float = 0.0
var smooth_y: float = 0.0

const SMOOTH_SPEED = 10.0
const KEYBOARD_SPEED = 2.0

func _process(delta):
	if not NetworkServer.is_phone_connected:
		var kx = Input.get_axis("ui_left", "ui_right")
		var ky = Input.get_axis("ui_up", "ui_down")
		if kx != 0 or ky != 0:
			tilt_x = kx * KEYBOARD_SPEED
			tilt_y = ky * KEYBOARD_SPEED
		else:
			tilt_x = 0.0
			tilt_y = 0.0

	smooth_x = lerp(smooth_x, tilt_x, delta * SMOOTH_SPEED)
	smooth_y = lerp(smooth_y, tilt_y, delta * SMOOTH_SPEED)
