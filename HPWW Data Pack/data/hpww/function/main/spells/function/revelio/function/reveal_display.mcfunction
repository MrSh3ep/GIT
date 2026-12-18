# Leave glow owned by another system alone, but refresh an existing reveal.
execute unless score @s target.glowing matches 1.. if data entity @s {Glowing:1b} run return 0
execute unless data entity @s {Glowing:1b} run data merge entity @s {Glowing:1b}
scoreboard players set @s target.glowing 140
