# Snapshot just the constant selections: callbacks can rewrite the live entries.
execute if data storage hpww:toggle_cast work run return 0
$execute unless data storage hpww:cooldown_state players.p$(owner).spells[{selection:{constant:1b}}] run return 0
$data modify storage hpww:toggle_cast work set value {current:"$(spell)",pending:[]}
$data modify storage hpww:toggle_cast work.pending append from storage hpww:cooldown_state players.p$(owner).spells[{selection:{constant:1b}}]
function hpww:main/spells/function/api/spell_cooldown/toggle/interrupt_next
data remove storage hpww:toggle_cast work
