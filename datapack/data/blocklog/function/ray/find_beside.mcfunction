# The view never crossed the placed block (e.g. a door clicked at an angle): look around the block in view
function blocklog:ray/start
execute if score @s bl.hit matches 0 run return 0
scoreboard players set @s bl.hit 0
execute store result storage blocklog:tmp pos.x int 1 run scoreboard players get @s bl.tx
execute store result storage blocklog:tmp pos.y int 1 run scoreboard players get @s bl.ty
execute store result storage blocklog:tmp pos.z int 1 run scoreboard players get @s bl.tz
function blocklog:ray/beside with storage blocklog:tmp pos
