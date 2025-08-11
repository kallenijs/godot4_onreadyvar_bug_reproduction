class_name CharacterFactory
extends RefCounted

var character_scene: PackedScene = preload("res://character.tscn")

# maybe it's the constant? const CHOSEN_ABILITIES
var chosen_abilities_scene: PackedScene = preload("res://abilities_controller_archer.tscn")

func build_character() -> CharacterBase:
	# Maybe add the character to the tree/game node immediately?
	var character = character_scene.instantiate()
	var chosen_abilities_controller = chosen_abilities_scene.instantiate()
	character.abilities_controller = chosen_abilities_controller
	character.add_child(chosen_abilities_controller)
	
	return character
