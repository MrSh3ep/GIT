# Imports v1 saves. New spells need no registration to use the live API.
execute if data storage pdb:main in.cooldowns.lumos run function hpww:main/spells/function/api/spell_cooldown/tick/spell {spell:"lumos"}
execute if data storage pdb:main in.cooldowns.levioso run function hpww:main/spells/function/api/spell_cooldown/tick/spell {spell:"levioso"}
execute if data storage pdb:main in.cooldowns.protego run function hpww:main/spells/function/api/spell_cooldown/tick/spell {spell:"protego"}
execute if data storage pdb:main in.cooldowns.depulso run function hpww:main/spells/function/api/spell_cooldown/tick/spell {spell:"depulso"}
execute if data storage pdb:main in.cooldowns.expelliarmus run function hpww:main/spells/function/api/spell_cooldown/tick/spell {spell:"expelliarmus"}
execute if data storage pdb:main in.cooldowns.disillusionment run function hpww:main/spells/function/api/spell_cooldown/tick/spell {spell:"disillusionment"}
execute if data storage pdb:main in.cooldowns.revelio run function hpww:main/spells/function/api/spell_cooldown/tick/spell {spell:"revelio"}
