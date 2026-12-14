function hpww:main/spells/function/api/spell_cooldown/icons/set_selected {spell:"disillusionment",selected:true}

# Add the active effect here. This runs as and at the caster.
execute at @s run playsound minecraft:entity.breeze.deflect master @s ~ ~ ~ 1 1.1
tellraw @s [{"text":"Disillusionment ","color":"#465861"},{"text":"activated","color":"white"}]
