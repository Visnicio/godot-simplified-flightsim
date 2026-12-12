## Base class for every input module, a module that you add to the aircraft so a player/entity
## can control the values of a certain module [br][br]
## This is an abstract class, because it works mostly as an interface, it should not be instantiated solely
@icon("res://addons/simplified_flightsim/aircraft_modules/AircraftModule_Node_icon.png")
@abstract
class_name AircraftInputModule extends AircraftModule

# VINI - this is probably garbage and should be using ReceiveInput instead
#@export var ControlActive: bool = true 
@export var ReceiveInput: bool = false


## Runs on [code]_unhandled_input[/code], only called if [code]ReceiveInput[/code] is set to true
@abstract
func receive_input(event) -> void
