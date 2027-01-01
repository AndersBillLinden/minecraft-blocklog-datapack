execute store result storage blocklog:tmp pos.x int 1 run scoreboard players get @s bl.p4x
execute store result storage blocklog:tmp pos.y int 1 run scoreboard players get @s bl.p4y
execute store result storage blocklog:tmp pos.z int 1 run scoreboard players get @s bl.p4z
function blocklog:break/vanished_at with storage blocklog:tmp pos
execute if score #vanished bl matches 0 run return 0
scoreboard players operation @s bl.tx = @s bl.p4x
scoreboard players operation @s bl.ty = @s bl.p4y
scoreboard players operation @s bl.tz = @s bl.p4z
scoreboard players operation @s bl.tid = @s bl.p4id
scoreboard players set @s bl.hit 1
