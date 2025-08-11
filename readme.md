To run the test, play the `/test/test_abilities.tscn` scene.

what appears to be happening: I should have called `await get_tree().process_frame`,
I was running scripts and doing things before Godot was finished setting up 
the full tree structure.

## Update: Fixed?

It appears what I need is patience: I am running and calling things before Godot 
is ready, I may be able to fix things with a few `get_tree().process_frame`.
