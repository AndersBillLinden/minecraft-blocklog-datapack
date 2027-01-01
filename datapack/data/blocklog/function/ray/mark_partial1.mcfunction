execute store result score @a[tag=bl.self,limit=1] bl.p1x run data get entity @s Pos[0]
execute store result score @a[tag=bl.self,limit=1] bl.p1y run data get entity @s Pos[1]
execute store result score @a[tag=bl.self,limit=1] bl.p1z run data get entity @s Pos[2]
scoreboard players operation @a[tag=bl.self,limit=1] bl.p1id = #here bl
