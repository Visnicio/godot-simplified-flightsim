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
class_name AircraftModule_ControlEngine



# Restricting engines to a tag can be used to control a group of engines only
# e.g. you can use RestrictEngineToTag=true and SearchTag="left" in the 
# inspector to control only the engines with the "left" tag (and a separate
# duplicate control for "right")
@export var RestrictEngineToTag: bool = false
@export var SearchTag: String = ""

@export var KeyStart: Key = Key.KEY_P
@export var KeyStop: Key = Key.KEY_O
@export var KeyUp: Key = Key.KEY_F
@export var KeyDown: Key = Key.KEY_V
@export var KeyMax: Key = Key.KEY_3
@export var KeyMid: Key = Key.KEY_2
@export var KeyMin: Key = Key.KEY_1

var engine_modules = []


# removed because it removed the intended use of Export, if I set it to false on export it would still receive input because of this
#func _ready():
	#ReceiveInput = true
	
func setup(aircraft_node):
	aircraft = aircraft_node
	if RestrictEngineToTag:
		engine_modules = aircraft.find_modules_by_type_and_tag("engine", SearchTag)
	else:
		engine_modules = aircraft.find_modules_by_type("engine")
	print("engines found: %s" % str(engine_modules))

func receive_input(event):
	if (event is InputEventKey) and (not event.echo):
		if event.pressed:
			match event.keycode:
				KeyStart:
					send_to_engines("engine_start")
				KeyStop:
					send_to_engines("engine_stop")
				KeyUp:
					send_to_engines("engine_increase_power", [0.05])
				KeyDown:
					send_to_engines("engine_increase_power", [-0.05])
				KeyMin:
					send_to_engines("engine_set_power", [0.0])
				KeyMid:
					send_to_engines("engine_set_power", [0.5])
				KeyMax:
					send_to_engines("engine_set_power", [1.0])

func send_to_engines(method_name: String, arguments: Array = []):
	for engine in engine_modules:
		engine.callv(method_name, arguments)
