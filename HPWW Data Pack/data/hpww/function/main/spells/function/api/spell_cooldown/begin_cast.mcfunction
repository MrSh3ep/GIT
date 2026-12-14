# Like read_cooldown, but a successful cast also ends the caster's other toggles.
# Use only on a cast that passed any non-cooldown requirements.
execute unless entity @s[type=minecraft:player] run return fail
$function hpww:main/spells/function/api/spell_cooldown/read_cooldown {spell:"$(spell)"}
execute if score @s cooldown_api matches 1.. run return 0
function hpww:main/spells/function/api/spell_cooldown/toggle/interrupt with storage hpww:cooldown_api context
# Deactivation callbacks are allowed to read or start their own cooldowns.
scoreboard players set @s cooldown_api 0
return 1
