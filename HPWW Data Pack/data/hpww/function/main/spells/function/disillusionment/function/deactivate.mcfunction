function hpww:main/spells/function/api/spell_cooldown/start_cooldown {spell:"disillusionment",time:3}
function hpww:main/spells/function/api/spell_cooldown/icons/set_selected {spell:"disillusionment",selected:false}

# Remove the active effect here. This runs as and at the caster.
execute at @s run playsound minecraft:entity.breeze.deflect master @s ~ ~ ~ 1 0.9
tellraw @s [{"text":"Disillusionment ","color":"#465861"},{"text":"deactivated | Cooldown: 3s","color":"white"}]
