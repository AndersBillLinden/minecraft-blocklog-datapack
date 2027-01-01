# advancement reward, runs as the player in the same tick the block was placed
# the advancement's criteria spell out the placed block's id in binary (read before revoking)
scoreboard players set #want bl 0
execute if entity @s[advancements={blocklog:place_block={b0_1=true}}] run scoreboard players add #want bl 1
execute if entity @s[advancements={blocklog:place_block={b1_1=true}}] run scoreboard players add #want bl 2
execute if entity @s[advancements={blocklog:place_block={b2_1=true}}] run scoreboard players add #want bl 4
execute if entity @s[advancements={blocklog:place_block={b3_1=true}}] run scoreboard players add #want bl 8
execute if entity @s[advancements={blocklog:place_block={b4_1=true}}] run scoreboard players add #want bl 16
execute if entity @s[advancements={blocklog:place_block={b5_1=true}}] run scoreboard players add #want bl 32
execute if entity @s[advancements={blocklog:place_block={b6_1=true}}] run scoreboard players add #want bl 64
execute if entity @s[advancements={blocklog:place_block={b7_1=true}}] run scoreboard players add #want bl 128
execute if entity @s[advancements={blocklog:place_block={b8_1=true}}] run scoreboard players add #want bl 256
execute if entity @s[advancements={blocklog:place_block={b9_1=true}}] run scoreboard players add #want bl 512
execute if entity @s[advancements={blocklog:place_block={b10_1=true}}] run scoreboard players add #want bl 1024
advancement revoke @s only blocklog:place_block
execute if score @s bl.ignore matches 1.. run return 0
tag @a remove bl.self
tag @s add bl.self
scoreboard players operation #ph bl = @s bl.hit
scoreboard players operation #px bl = @s bl.tx
scoreboard players operation #py bl = @s bl.ty
scoreboard players operation #pz bl = @s bl.tz
scoreboard players set #fluid bl 0
execute at @s run function blocklog:ray/find_start
execute if score @s bl.hit matches 0 if score @s bl.shit matches 1 run function blocklog:ray/use_skip
execute if score @s bl.hit matches 0 at @s run function blocklog:ray/find_beside
execute if score @s bl.shit matches 1 if score #ph bl matches 1 if score @s bl.tx = #px bl if score @s bl.ty = #py bl if score @s bl.tz = #pz bl run function blocklog:ray/use_skip
scoreboard players set #fluid bl 0
data modify storage blocklog:log args set value {action:"placed",block:"unknown",id:-1,extra:"",note:""}
execute store result storage blocklog:log args.id int 1 run scoreboard players get #want bl
execute if score @s bl.hit matches 1 run function blocklog:log/at_target
execute if score @s bl.hit matches 0 run function blocklog:log/at_player
function blocklog:log/emit
tag @s remove bl.self
