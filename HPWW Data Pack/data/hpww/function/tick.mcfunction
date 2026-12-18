# Advance gameplay cooldowns before any spell input or HUD draws.
function hpww:main/spells/function/api/spell_cooldown/tick

#targeting API
execute as @a at @s run function hpww:main/spells/function/lumos/tick

# Wand Crafting Table
    execute as @e[type=item_display,tag=hpww.custom_block] at @s if entity @a[distance=..10,limit=1] run function hpww:main/block/as_blocks

    function hpww:main/wand_crafting/main/tick

    execute as @e[type=minecraft:interaction,tag=hpww.wand_crafting_table.block.interaction] at @s if data entity @s attack.player run function hpww:main/wand_crafting/break_on_click


# Protego must see the dropped wand before maintenance replaces it.
        #protego
        execute as @a[scores={SpellWheelStatus=1}] at @s run function hpww:main/spells/function/protego/q_input


#Drop Prevention
        execute as @a[scores={SpellWheelStatus=1,spell_wheel_maintenance_timer=0}] at @s run function hpww:main/spellwheel/wheel/function/maintenance


# Sync the held page before drawing so a flip cannot render the previous page.
        execute as @a[scores={SpellWheelStatus=1}] run function hpww:main/spellwheel/wheel/function/sfx/change_page
        execute as @a[scores={SpellWheelStatus=1,spell_wheel_display_timer=1..}] run scoreboard players remove @s spell_wheel_display_timer 1
        execute as @a[scores={SpellWheelStatus=1,spell_wheel_display_dirty=1..}] run function hpww:main/spellwheel/wheel/function/display/start
        execute as @a[scores={SpellWheelStatus=1,spell_wheel_display_dirty=0,spell_wheel_display_timer=0}] run function hpww:main/spellwheel/wheel/function/display/start

        execute as @a[scores={SpellWheelStatus=1,spell_wheel_maintenance_timer=1..}] run scoreboard players remove @s spell_wheel_maintenance_timer 1




# Cache each player's UUID so spells can keep track of who cast them.
    # Cached on load/first join.



# Protego's shield and hit animation tick only while actually playing.
    execute as @a[scores={protego_activated=1..}] at @s run function hpww:main/spells/function/protego/tick
    execute as @a[scores={protego_block_timer=1..}] at @s run function hpww:main/spells/function/protego/block_tick
    function hpww:main/spells/function/expelliarmus/function/disarmed_wand/tick
    execute as @e[type=#hpww:excluded_revelio,scores={target.glowing=1..}] run function hpww:main/spells/function/revelio/function/tick_display


    function hpww:main/spellwheel/wheel/function/remove_extra_wands

    execute as @a[scores={SpellWheelStatus=1}] run function hpww:main/spellwheel/wheel/function/display/item_wheel/tick

# Spell Wheel Settings triggers
execute as @a[scores={spell_wheel_tutorial_chat=1..}] run function hpww:main/spellwheel/wheel/tutorial/chat_trigger
execute as @a[scores={spell_wheel_tutorial_disable=1..}] run function hpww:main/spellwheel/wheel/tutorial/disable_trigger
execute as @a[scores={settings_menu_bind_spell=1..}] run function hpww:main/spellwheel/wheel/function/settings_menu/bind_spell
execute as @a[scores={settings_menu_cancel=1..}] run function hpww:main/spellwheel/wheel/function/settings_menu/cancel
execute as @a[scores={settings_menu_reset_player_data=1..}] run function hpww:main/spellwheel/wheel/function/settings_menu/reset_player_data
execute as @a[scores={settings_menu_button_cooldown=1..}] run function hpww:main/spellwheel/wheel/function/settings_menu/settings_cooldown




#right click detection spell wheel
execute as @a[scores={right_click_timer=1..}] at @s run function hpww:main/spellwheel/wheel/function/pages/right_click/detect/rc_tick
execute as @a[scores={right_click_timer=0,right_click_count=1..}] at @s run function hpww:main/spellwheel/wheel/function/pages/right_click/detect/rc_tick

#left click detection spell wheel
execute as @a[scores={left_click_timer=1..}] at @s run function hpww:main/spellwheel/wheel/function/pages/left_click/detect/lc_tick
execute as @a[scores={left_click_timer=0,left_click_count=1..}] at @s run function hpww:main/spellwheel/wheel/function/pages/left_click/detect/lc_tick


#left click tick for display etc
execute as @a[scores={lumos_activated=1,SpellWheelStatus=0}] run function hpww:main/spellwheel/main_wand/tick

#Join Detection
execute as @a unless score @s Joined matches 1.. run tag @s add new_player
execute as @a[tag=new_player] run function hpww:first_join


execute as @a[scores={basic_cast_cooldown=1..}] run scoreboard players remove @s basic_cast_cooldown 1

function hpww:main/spells/function/api/spell_trails/private/tick


function hpww:main/spells/function/levioso/function/tick

#brewing
function hpww:main/brewing/cauldron/tick

#level and field_guide
function hpww:main/spells/function/api/level/tick
function hpww:main/shaders/grayscale/internal/tick

execute as @a at @s run function hpww:main/field_guide/tick




#structures
function hpww:main/structures/unicorns_den/structure/tick
