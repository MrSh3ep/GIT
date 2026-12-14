tag @s add protego_owner_check

# Exclude the caster from all shield rebounds, including overlap separation.
execute at @e[type=item_display,tag=aj.protego.root,limit=1,sort=nearest] as @e[distance=0..1.8,tag=!protego_owner_check,tag=!hpww.trail,type=!item_display] facing entity @s feet run function hpww:main/spells/function/protego/bounce

# Spell trails call block themselves when their swept path actually hits this player.
tag @s remove protego_owner_check

execute as @s at @s run tp @e[tag=aj.protego.root, type=item_display, limit=1, sort=nearest] ~ ~0.01 ~ ~ 0

effect give @s slowness 1 1 true

