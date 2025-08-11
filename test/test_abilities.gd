extends Node

func test_character_builder_abilities():
	var character = CharacterFactory.new().build_character()
	get_tree().root.add_child(character)
	
	#print("1. BEFORE AWAIT PROCESS_FRAME")
	print("Character: ", character)
	print("Character abilities controller: ", character.abilities_controller)
	print("Character abilities controller's character: ", character.abilities_controller.character)
	print("Abilities controller' ability: ", character.abilities_controller.ability)
	print("Abilities controller' ability's character: ", character.abilities_controller.ability.character)
	
	await get_tree().process_frame
	print("2. AFTER AWAIT PROCESS_FRAME")
	print("Character: ", character)
	print("Character abilities controller: ", character.abilities_controller)
	print("Character abilities controller's character: ", character.abilities_controller.character)
	print("Abilities controller' ability: ", character.abilities_controller.ability)
	print("Abilities controller' ability's character: ", character.abilities_controller.ability.character)
	
	## Output for test_character_builder_abilities():
	# Error: Parent node is busy setting up children, `add_child()` failed. Consider using `add_child.call_deferred(child)` instead.
	
	#Character: Node2D:<Node2D#31088182622>
	#Character abilities controller: AbilitiesControllerArcher:<Node2D#31104959839>
	#Character abilities controller's character: <null>
	#Abilities controller' ability: AbilityShootarrow:<Node2D#31121737056>
	#Abilities controller' ability's character: <null>


	## Output for test_character_builder_abilities.call_deferred():
	#Character: Node2D:<Node2D#31088182622>
	#Character abilities controller: AbilitiesControllerArcher:<Node2D#31104959839>
	#Character abilities controller's character: <null>
	#Abilities controller' ability: AbilityShootarrow:<Node2D#31121737056>
	#Abilities controller' ability's character: <null>
	
	## Output for same calls after `await get_tree().process_frame`
	# Solved! All is well. I am a Godot noob.


func _ready():
	# Requires call deferred! Otherwise 'parent is busy setting up children'
	test_character_builder_abilities.call_deferred()
	#test_character_builder_abilities()
