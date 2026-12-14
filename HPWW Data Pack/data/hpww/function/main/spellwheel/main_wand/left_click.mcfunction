#ran from left click main




execute if score @s lumos_activated matches 1 run return run function hpww:main/spells/function/lumos/lumos_cooldown
execute if score @s disillusionment_activated matches 1 run return run function hpww:main/spells/function/disillusionment/function/deactivate


tellraw @s "No Action. (No Activated Spell!)"