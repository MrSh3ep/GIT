function hpww:main/spells/function/api/spell_cooldown/begin_cast {spell:"depulso"}
execute if score @s cooldown_api matches 1.. run return run function hpww:main/spells/function/depulso/depulso_cooldown_sfx

function hpww:main/spells/function/depulso/start_vfx

function hpww:main/spells/function/api/spell_cooldown/start_cooldown {spell:"depulso",time:2}
function hpww:main/spells/function/api/spell_cooldown/icons/flash_selected {spell:"depulso",ticks:20}

execute anchored eyes positioned ^ ^ ^ positioned ~ ~-1 ~ anchored feet run function hpww:main/spells/function/api/spell_trails/api/spell_trail_start {end_function_namespace:"hpww",end_function:"main/spells/function/depulso/depulso_spell_start",color_1:[0.63,0.53,0.78], color_2:[0.46,0.33,0.65], speed:2400, life_ticks:20, color:"depulso", dynamic_light:true}

execute at @s run playsound minecraft:entity.wind_charge.wind_burst master @a[distance=0..25] ~ ~ ~ 1 1.1
