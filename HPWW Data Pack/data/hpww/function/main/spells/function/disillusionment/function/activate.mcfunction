function hpww:main/spells/function/api/spell_cooldown/icons/set_selected {spell:"disillusionment",selected:true}


effect give @s invisibility infinite 1 true
execute at @s run playsound minecraft:entity.breeze.deflect master @s ~ ~ ~ 1 1.1
tellraw @s [{"text":"Disillusionment ","color":"#74909f"},{"text":"dectivated","color":"white"}]
