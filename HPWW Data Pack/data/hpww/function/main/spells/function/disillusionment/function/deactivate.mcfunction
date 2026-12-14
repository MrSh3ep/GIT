function hpww:main/spells/function/api/spell_cooldown/start_cooldown {spell:"disillusionment",time:3}
function hpww:main/spells/function/api/spell_cooldown/icons/set_selected {spell:"disillusionment",selected:false}

effect clear @s invisibility
execute at @s run playsound minecraft:entity.breeze.deflect master @s ~ ~ ~ 1 0.9
tellraw @s [{"text":"Disillusionment ","color":"#74909f"},{"text":"deactivated | Cooldown: 3s","color":"white"}]
