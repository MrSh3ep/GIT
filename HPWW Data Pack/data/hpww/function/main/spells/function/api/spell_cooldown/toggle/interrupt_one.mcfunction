$execute if data storage hpww:toggle_cast work{current:"$(spell)"} run return 0
$execute if data storage hpww:gobal_spell_data "$(spell)".toggle.deactivate at @s run function hpww:main/spells/function/api/spell_cooldown/toggle/run_deactivate with storage hpww:gobal_spell_data "$(spell)".toggle
