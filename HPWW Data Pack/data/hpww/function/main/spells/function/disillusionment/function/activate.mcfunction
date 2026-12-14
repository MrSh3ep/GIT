function hpww:main/spells/function/api/spell_cooldown/icons/set_selected {spell:"disillusionment",selected:true}


effect give @s invisibility infinite 1 true
function hpww:main/shaders/grayscale/apply
scoreboard players set @s disillusionment_activated 1
particle trial_spawner_detection_ominous ~ ~-0.5 ~ .3 1 .3 0.3 17


execute at @s run playsound minecraft:entity.breeze.deflect master @s ~ ~ ~ 1 1.1
tellraw @s [{"text":"Disillusionment ","color":"#74909f"},{"text":"dectivated","color":"white"}]