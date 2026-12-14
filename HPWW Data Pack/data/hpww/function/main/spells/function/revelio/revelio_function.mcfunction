function hpww:main/spells/function/api/spell_cooldown/begin_cast {spell:"revelio"}
execute if score @s cooldown_api matches 1.. at @s run return run function hpww:main/spells/function/revelio/revelio_cooldown_sfx

tellraw @a[distance=0..25] [{"text":"<"},{"selector":"@s"},{text:">"},{text:" Revelio!", bold:false, italic:true, color:"#74909f"}]
function hpww:main/spells/function/api/spell_cooldown/start_cooldown {spell:"revelio",time:3}
function hpww:main/spells/function/api/spell_cooldown/icons/flash_selected {spell:"revelio",ticks:20}


playsound minecraft:entity.evoker.cast_spell master @a[distance=0..15] ~ ~ ~
execute as @e[distance=0.01..17] run function hpww:main/spells/function/revelio/function/reveal