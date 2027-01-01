execute store result storage blocklog:tmp pos.x int 1 run scoreboard players get @s bl.p2x
execute store result storage blocklog:tmp pos.y int 1 run scoreboard players get @s bl.p2y
execute store result storage blocklog:tmp pos.z int 1 run scoreboard players get @s bl.p2z
function blocklog:break/vanished_at with storage blocklog:tmp pos
execute if score #vanished bl matches 0 run return 0
scoreboard players operation @s bl.tx = @s bl.p2x
scoreboard players operation @s bl.ty = @s bl.p2y
scoreboard players operation @s bl.tz = @s bl.p2z
scoreboard players operation @s bl.tid = @s bl.p2id
scoreboard players set @s bl.hit 1
