execute unless entity @s[type=minecraft:player] run return fail
scoreboard players reset @s hpww.gray.fade
posteffect remove @s hpww:grayscale/fade_out
return run posteffect add @s hpww:grayscale
