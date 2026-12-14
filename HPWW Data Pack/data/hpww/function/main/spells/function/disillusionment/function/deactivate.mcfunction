function hpww:main/spells/function/api/spell_cooldown/start_cooldown {spell:"disillusionment",time:3}
function hpww:main/spells/function/api/spell_cooldown/icons/set_selected {spell:"disillusionment",selected:false}

effect clear @s invisibility
function hpww:main/shaders/grayscale/clear
scoreboard players set @s disillusionment_activated 0
particle trial_spawner_detection_ominous ~ ~-0.5 ~ .3 1 .3 0.3 17

execute at @s run playsound minecraft:entity.breeze.deflect master @s ~ ~ ~ 1 0.9
tellraw @s [{"text":"Disillusionment ","color":"#74909f"},{"text":"deactivated | Cooldown: 3s","color":"white"}]
