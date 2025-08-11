class_name AbilityBase
extends Node2D

@export var ability_effect: Node2D

# @export var in original
@onready var character: CharacterBase = get_parent().get_parent()
