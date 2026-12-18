execute if entity @s[type=#hpww:excluded_revelio,tag=can_be_revealed] run return run function hpww:main/spells/function/revelio/function/reveal_display
execute if entity @s[type=!#hpww:excluded_revelio] run effect give @s minecraft:glowing 7 1 true
