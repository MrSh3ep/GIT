execute unless data storage hpww:toggle_cast work.pending[0] run return 0
function hpww:main/spells/function/api/spell_cooldown/toggle/interrupt_one with storage hpww:toggle_cast work.pending[0]
data remove storage hpww:toggle_cast work.pending[0]
execute if data storage hpww:toggle_cast work.pending[0] run function hpww:main/spells/function/api/spell_cooldown/toggle/interrupt_next
