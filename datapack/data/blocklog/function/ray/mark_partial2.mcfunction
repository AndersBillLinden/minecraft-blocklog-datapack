execute store result score @a[tag=bl.self,limit=1] bl.p2x run data get entity @s Pos[0]
execute store result score @a[tag=bl.self,limit=1] bl.p2y run data get entity @s Pos[1]
execute store result score @a[tag=bl.self,limit=1] bl.p2z run data get entity @s Pos[2]
scoreboard players operation @a[tag=bl.self,limit=1] bl.p2id = #here bl
