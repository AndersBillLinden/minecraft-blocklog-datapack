execute store result storage blocklog:tmp pos.x int 1 run scoreboard players get @s bl.p3x
execute store result storage blocklog:tmp pos.y int 1 run scoreboard players get @s bl.p3y
execute store result storage blocklog:tmp pos.z int 1 run scoreboard players get @s bl.p3z
function blocklog:break/vanished_at with storage blocklog:tmp pos
execute if score #vanished bl matches 0 run return 0
scoreboard players operation @s bl.tx = @s bl.p3x
scoreboard players operation @s bl.ty = @s bl.p3y
scoreboard players operation @s bl.tz = @s bl.p3z
scoreboard players operation @s bl.tid = @s bl.p3id
scoreboard players set @s bl.hit 1
