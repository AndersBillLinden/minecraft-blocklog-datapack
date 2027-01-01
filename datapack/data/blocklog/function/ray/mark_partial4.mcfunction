execute store result score @a[tag=bl.self,limit=1] bl.p4x run data get entity @s Pos[0]
execute store result score @a[tag=bl.self,limit=1] bl.p4y run data get entity @s Pos[1]
execute store result score @a[tag=bl.self,limit=1] bl.p4z run data get entity @s Pos[2]
scoreboard players operation @a[tag=bl.self,limit=1] bl.p4id = #here bl
