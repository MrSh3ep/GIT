scoreboard players remove @s target.glowing 1
execute unless score @s target.glowing matches 0 run return 0
data merge entity @s {Glowing:0b}
scoreboard players reset @s target.glowing
