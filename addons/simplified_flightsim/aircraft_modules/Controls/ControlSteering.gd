# This script is just an example of one way to implement a control module
# the way input is handled here is by no means a requirement whatsoever
# You can (and are actually expected to) modify this or write your own module

# ControlFlaps.gd -> shows an example of hardcoded key input via Input.is_key_pressed()
#   passing a keycode
# 
# ControlLandingGear.gd -> shows an example of hardcoded key input via matching
#   event.keycode against a list of keycodes
# 
# ControlEnergyContainer.gd and ControlEngine.gd -> show example of configuring key inputs
#   via keycodes assigned via @export var from a list of keys
# 
# ControlSteering.gd -> shows an example of input handling via input map from the Godot project
#   settings (which is probably what you should do for a regular game)

extends AircraftInputModule
class_name AircraftModule_ControlSteering

## There should be only one steering and one steering control in the aircraft
var steering_module: AircraftModule_Steering = null

# removed because it removed the intended use of Export, if I set it to false on export it would still receive input because of this
#func _ready():
	#ReceiveInput = true


func setup(aircraft_node):
	aircraft = aircraft_node
	steering_module = aircraft.find_modules_by_type("steering").pop_front()
	print("steering found: %s" % str(steering_module))

func receive_input(event):
	if steering_module == null:
		push_warning("No Steering Module in this Aircraft - " + str(aircraft))
		return
	
	if (event is InputEventKey) and (not event.echo):
		
		var axis_z = 0.0
		if Input.is_action_pressed("roll_left"):
			axis_z -= 1.0
		if Input.is_action_pressed("roll_right"):
			axis_z += 1.0
		
		steering_module.set_z(axis_z)
		
		var axis_x = 0.0
		if Input.is_action_pressed("pitch_down"):
			axis_x -= 1.0
		if Input.is_action_pressed("pitch_up"):
			axis_x += 1.0
		
		steering_module.set_x(axis_x)
		
		# Y axis positive turns plane left
		var axis_y = 0.0
		if Input.is_action_pressed("yaw_left"):
			axis_y += 1.0
		if Input.is_action_pressed("yaw_right"):
			axis_y -= 1.0
		
		steering_module.set_y(axis_y)
