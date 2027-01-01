# as/at the player (tagged bl.self); finds the first block along the view whose id is #want.
# Other blocks are ignored: a door or fence fills only part of its cell, so the view can pass it.
scoreboard players set @s bl.hit 0
scoreboard players set @s bl.shit 0
scoreboard players set #steps bl 0
function blocklog:util/dim
execute anchored eyes positioned ^ ^ ^ anchored feet run function blocklog:ray/find_step
