# Compatibility file for the older add_spell.py. Live timers never poll PDB.
return 0
execute if data storage pdb:main out.cooldowns.disillusionment run scoreboard players set @s cooldown_api_active 1
execute if data storage pdb:main out.cooldowns.revelio run scoreboard players set @s cooldown_api_active 1
