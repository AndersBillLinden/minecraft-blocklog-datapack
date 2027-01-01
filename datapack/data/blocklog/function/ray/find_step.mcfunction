execute if block ~ ~ ~ #blocklog:ray_pass run return run function blocklog:ray/find_next
execute store result score #here bl run function blocklog:id/n0
execute unless score #here bl = #want bl run return run function blocklog:ray/find_next
execute if block ~ ~ ~ #blocklog:thin_floor if function blocklog:ray/above_thin run return run function blocklog:ray/find_skip
execute if block ~ ~ ~ #blocklog:center unless function blocklog:ray/in_center run return run function blocklog:ray/find_skip
function blocklog:ray/hit
