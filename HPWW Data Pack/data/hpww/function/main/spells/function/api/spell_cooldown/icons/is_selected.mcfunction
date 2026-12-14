execute unless entity @s[type=minecraft:player] run return 0
$execute unless data storage hpww:gobal_spell_data "$(spell)".Keys run return 0
$data modify storage hpww:cooldown_api context set value {spell:"$(spell)"}
function hpww:main/spells/function/api/spell_cooldown/state/context
execute store result score #cd.found cooldown_api run function hpww:main/spells/function/api/spell_cooldown/state/select with storage hpww:cooldown_api context
execute if score #cd.found cooldown_api matches 1 if data storage hpww:cooldown_api work.entry.selection{constant:1b} run return 1
return 0
