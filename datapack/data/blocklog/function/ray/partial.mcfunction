# a door, fence...: remember it once (a marker shows the cell is done) and look on behind it
scoreboard players set #seen bl 0
execute align xyz if entity @e[type=minecraft:marker,tag=bl.cell,distance=..0.1] run scoreboard players set #seen bl 1
execute if score #seen bl matches 1 run return run function blocklog:ray/next
execute if score #n bl matches 4.. run return run function blocklog:ray/hit
scoreboard players add #n bl 1
execute store result score #here bl run function blocklog:id/n0
execute align xyz summon minecraft:marker run function blocklog:ray/mark_partial
function blocklog:ray/next
