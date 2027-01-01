scoreboard players set @s bl.shit 1
scoreboard players operation @s bl.sid = #want bl
execute align xyz summon minecraft:marker run function blocklog:ray/mark_skip
function blocklog:ray/find_next
