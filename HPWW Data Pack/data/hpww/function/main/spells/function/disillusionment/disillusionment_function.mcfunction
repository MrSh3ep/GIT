# Cast again to deactivate. A cooldown only starts when the spell turns off.
execute unless entity @s[type=minecraft:player] run return fail
execute store result score #cd.toggle cooldown_api run function hpww:main/spells/function/api/spell_cooldown/icons/is_selected {spell:"disillusionment"}
execute if score #cd.toggle cooldown_api matches 1 at @s run return run function hpww:main/spells/function/disillusionment/function/deactivate

function hpww:main/spells/function/api/spell_cooldown/read_cooldown {spell:"disillusionment"}
execute if score @s cooldown_api matches 1.. at @s run return run function hpww:main/spells/function/disillusionment/disillusionment_cooldown_sfx
return run execute at @s run function hpww:main/spells/function/disillusionment/function/activate
