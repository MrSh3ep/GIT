execute unless entity @s[type=minecraft:player] run return fail
execute if score @s hpww.gray.fade matches 1.. run return 0
execute store success score @s hpww.gray.fade run posteffect remove @s hpww:grayscale
execute unless score @s hpww.gray.fade matches 1 run return 0
posteffect add @s hpww:grayscale/fade_out

scoreboard players set @s hpww.gray.fade 45
return 1
