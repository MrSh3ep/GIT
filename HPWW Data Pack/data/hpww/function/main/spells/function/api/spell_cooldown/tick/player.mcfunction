# Legacy save import, run once when a player first gets a v2 owner ID.
function pdb:get_me_cached
execute unless data storage pdb:main out.cooldowns run return 0
data modify storage pdb:main in set from storage pdb:main out
function hpww:main/spells/function/api/spell_cooldown/tick/global_pause with storage hpww:cooldown_api legacy

# The legacy generator appends new spell names to this check and tick/registry.
scoreboard players set @s cooldown_api_active 1
execute unless data storage pdb:main in.cooldowns.expelliarmus unless data storage pdb:main in.cooldowns.depulso unless data storage pdb:main in.cooldowns.lumos unless data storage pdb:main in.cooldowns.levioso unless data storage pdb:main in.cooldowns.protego unless data storage pdb:main in.cooldowns.disillusionment unless data storage pdb:main in.cooldowns.revelio run scoreboard players set @s cooldown_api_active 0
execute if score @s cooldown_api_active matches 1 run function hpww:main/spells/function/api/spell_cooldown/tick/registry
data remove storage pdb:main in.cooldowns
function pdb:save_me
scoreboard players set @s cooldown_api_active 0
