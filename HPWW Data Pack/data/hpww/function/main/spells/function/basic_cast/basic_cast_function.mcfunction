return fail
#ran from left click single detect 
scoreboard players set @s left_click_timer 0
scoreboard players set @s left_click_count 0

execute if score @s basic_cast_cooldown matches 1.. run return fail

execute unless score @s basic_cast_cooldown matches 0 run return run function hpww:main/spells/function/basic_cast/basic_cast_function

scoreboard players set @s basic_cast_cooldown 10
function hpww:main/spells/function/api/spell_cooldown/begin_cast {spell:"basic_cast"}

execute anchored eyes positioned ^ ^ ^ positioned ~ ~-1 ~ anchored feet run function hpww:main/spells/function/api/spell_trails/api/spell_trail_start {end_function_namespace:"hpww",end_function:"main/spells/function/basic_cast/basic_cast_damage", color_1:[1.0,0.22,0.22], color_2:[1.0,0.45,0.22], speed:2400, life_ticks:20, color:"basic_cast", dynamic_light:false}

playsound minecraft:entity.breeze.jump master @a ~ ~ ~ 3

#tp done in tick function
