execute store result score @a[tag=bl.self,limit=1] bl.p3x run data get entity @s Pos[0]
execute store result score @a[tag=bl.self,limit=1] bl.p3y run data get entity @s Pos[1]
execute store result score @a[tag=bl.self,limit=1] bl.p3z run data get entity @s Pos[2]
scoreboard players operation @a[tag=bl.self,limit=1] bl.p3id = #here bl
