

execute if score #startup_message_player startup_message matches 1 run tellraw @a ["",{color:"dark_gray",text:"---------------------------------------------\n"},{color:"#FFCA50",text:"H"},{color:"#FEC955",text:"a"},{color:"#FEC859",text:"r"},{color:"#FDC75E",text:"r"},{color:"#FDC663",text:"y "},{color:"#FCC46C",text:"P"},{color:"#FBC471",text:"o"},{color:"#FBC376",text:"t"},{color:"#FAC27B",text:"t"},{color:"#FAC17F",text:"e"},{color:"#F9C084",text:"r "},{color:"#F8BE8D",text:"⚡ "},{color:"#F7BC97",text:"A"},{color:"#F7BB9C",text:"n"},{color:"#F6BAA0",text:"d "},{color:"#F5B9AA",text:"T"},{color:"#F5B8AF",text:"h"},{color:"#F4B7B3",text:"e "},{color:"#F3B5BD",text:"W"},{color:"#F3B4C2",text:"i"},{color:"#F2B3C6",text:"z"},{color:"#F2B2CB",text:"a"},{color:"#F1B1D0",text:"r"},{color:"#F1B0D4",text:"d"},{color:"#F0AFD9",text:"i"},{color:"#F0AEDE",text:"n"},{color:"#EFAEE3",text:"g "},{color:"#EEACEC",text:"W"},{color:"#EEABF1",text:"o"},{color:"#EDAAF6",text:"r"},{color:"#EDA9FA",text:"l"},{color:"#ECA8FF",text:"d\n"},{color:"white",text:"M"},{color:"#F9FAFB",text:"a"},{color:"#F4F6F7",text:"d"},{color:"#EEF1F4",text:"e "},{color:"#E3E7EC",text:"B"},{color:"#DDE3E8",text:"y"},{color:"#D8DEE4",text:": "},{color:"#CDD4DD",text:"M"},{color:"#C7D0D9",text:"r"},{color:"#C1CBD5",text:"S"},{color:"#BCC6D1",text:"h"},{color:"#B6C1CE",text:"3"},{color:"#B1BDCA",text:"e"},{color:"#ABB8C6",text:"p\n"},{color:"gray",text:"Need Help? Visit the "},{color:"green",text:"Modrinth",click_event:{action:"open_url",url:"https://modrinth.com/datapack/harry-potter-wizarding-world"},hover_event:{action:"show_text",value:["",{color:"gray",italic:true,text:"Click To Visit The "},{color:"green",italic:true,text:"Modrinth "},{color:"gray",italic:true,text:"Page"}]}},{color:"gray",text:" Page, "},{color:"#A6A1FF",text:"Discord, ",click_event:{action:"open_url",url:"https://discord.com/invite/G2Wkg9CFuE"},hover_event:{action:"show_text",value:["",{text:"Click To Visit The "},{color:"#878BF2",text:"Discord"}]}},{color:"gray",text:"or "},{color:"white",text:"Github\n",click_event:{action:"open_url",url:"https://github.com/MrSheep11/Harry-Potter-And-The-Wizarding-World"},hover_event:{action:"show_text",value:["",{text:"Click here to go to the Official Github"}]}},{color:"dark_gray",text:"---------------------------------------------"}]
  scoreboard objectives add startup_message dummy
  execute unless score #startup_message_player startup_message matches 0.. run scoreboard players set #startup_message_player startup_message 1

  kill @e[type=armor_stand, tag=levioso_active]

  scoreboard objectives add hpww.levioso.caster0 dummy
  scoreboard objectives add hpww.levioso.caster1 dummy
  scoreboard objectives add hpww.levioso.caster2 dummy
  scoreboard objectives add hpww.levioso.caster3 dummy
  scoreboard objectives add hpww.levioso.combo_at dummy
  execute as @a run function hpww:main/spells/function/levioso/function/reset_air_drag
  execute as @a run attribute @s gravity base reset
  execute as @e[tag=levioso_active] at @s run function hpww:main/spells/function/levioso/function/end
  tag @e remove levioso_active
  scoreboard objectives add levioso_spell_active.timer dummy
  scoreboard objectives add levioso_spell_active.hit_count dummy
  scoreboard objectives add levioso_spell_active.timer_display dummy

  advancement grant @a only hpww:spells/unlocked/depulso_unlocked
  advancement grant @a only hpww:spells/unlocked/levioso_unlocked
  advancement grant @a only hpww:spells/unlocked/expelliarmus_unlocked
  advancement grant @a only hpww:spells/unlocked/lumos_unlocked
advancement grant @a only hpww:spells/unlocked/disillusionment_unlocked
advancement grant @a only hpww:spells/unlocked/revelio_unlocked


  recipe give @a hpww:field_guide

    


# item_wheel api
function hpww:main/spells/function/api/item_wheel/allowed_items
scoreboard objectives add item_wheel_state dummy
scoreboard objectives add item_wheel_shift_down dummy
scoreboard players set @a item_wheel_state 0
scoreboard players set @a item_wheel_shift_down 0


execute as @a unless score @s HasPreset matches 1 run scoreboard players set @s HasPreset 0
execute as @a unless score @s new_player_storage matches 1 run scoreboard players set @s new_player_storage 0

#Wand Crafting Table Item Detection
    scoreboard objectives add oak_log dummy
    scoreboard objectives add spruce_log dummy
    scoreboard objectives add birch_log dummy
    scoreboard objectives add dark_oak_log dummy
    scoreboard objectives add acacia_log dummy
    scoreboard objectives add jungle_log dummy
    scoreboard objectives add mangrove_log dummy
    scoreboard objectives add cherry_log dummy
    scoreboard objectives add pale_oak_log dummy

    scoreboard objectives add unicorn_hair dummy
    scoreboard objectives add dragon_heartstring dummy
    scoreboard objectives add phoenix_feather dummy


    scoreboard objectives add hpww.wand_crafting.ready dummy
  

#Spell Wheel
advancement revoke @a only hpww:blocks/main_wand/right_click_settings_button
advancement revoke @a only hpww:blocks/main_wand/right_click_exit_wheel_button
execute as @s if score @s SpellWheelStatus matches 0 run advancement revoke @a only hpww:blocks/main_wand/right_click_main_wand
advancement revoke @a only hpww:pages/lc_cooldown
advancement revoke @a only hpww:pages/rc_cooldown







    scoreboard objectives add pdb dummy
    scoreboard objectives add new_player_storage dummy
    scoreboard objectives add HasPreset dummy
    scoreboard objectives add SpellWheelStatus dummy
    scoreboard objectives add kill_tile dummy
    scoreboard objectives add spell_wheel_cache_dirty dummy
    scoreboard players set @a spell_wheel_cache_dirty 1
    scoreboard objectives add spell_wheel_display_timer dummy
    scoreboard players set @a spell_wheel_display_timer 0
    scoreboard objectives add spell_wheel_display_dirty dummy
    scoreboard players set @a spell_wheel_display_dirty 0
    scoreboard objectives add spell_wheel_maintenance_timer dummy
    scoreboard players set @a spell_wheel_maintenance_timer 0

    #Spell Wheel SFX
    scoreboard objectives add HotbarSound dummy
    scoreboard objectives add SelectedSlot dummy
    scoreboard objectives add SelectedSlot.1 dummy
    
    scoreboard objectives add LastSelectedSlot dummy

    # Settings Menu
    scoreboard objectives add settings_menu_cancel trigger
    scoreboard objectives add settings_menu_bind_spell trigger
    scoreboard objectives add settings_menu_reset_player_data trigger
    scoreboard objectives add spell_wheel_tutorial_chat trigger
    scoreboard objectives add spell_wheel_tutorial_disable trigger
    scoreboard objectives add spell_wheel_tutorial_disabled dummy
    scoreboard objectives add settings_menu_button_cooldown dummy
    scoreboard players set @a settings_menu_button_cooldown 0
    scoreboard objectives add settings_bind_encoded dummy
    scoreboard objectives add settings_bind_spell dummy
    scoreboard objectives add settings_bind_page dummy
    scoreboard objectives add settings_bind_slot dummy
    scoreboard objectives add settings_bind_const dummy
    scoreboard players set #100 settings_bind_const 100
    scoreboard players set #10000 settings_bind_const 10000


    recipe give @a hpww:dragon_heartstring
    recipe give @a hpww:unicorn_hair
    recipe give @a hpww:phoenix_feather
    recipe give @a hpww:wand_crafting_table
    advancement revoke @a only hpww:blocks/main_wand/right_click_settings_button


    #Right Click
        scoreboard objectives add right_click_advancement_cooldown dummy
        scoreboard players set @a right_click_advancement_cooldown 0
        scoreboard objectives add right_click_timer dummy
        scoreboard objectives add right_click_count dummy
        scoreboard players set @a right_click_timer 1
        scoreboard players set @a right_click_count 0

    #Leftg Click
        scoreboard objectives add left_click_advancement_cooldown dummy
        scoreboard players set @a left_click_advancement_cooldown 0
        scoreboard objectives add left_click_timer dummy
        scoreboard objectives add left_click_count dummy
        scoreboard players set @a left_click_timer 1
        scoreboard players set @a left_click_count 0

        #global numbers
        scoreboard objectives add number_1 dummy
        scoreboard players set @a number_1 1

        scoreboard objectives add number_2 dummy
        scoreboard players set @a number_2 2
        scoreboard objectives add number_20 dummy
        scoreboard players set @a number_20 20

        scoreboard objectives add number_0 dummy
        scoreboard players set #fake_player_zero_number number_0 0




    

#Spell API
    function hpww:main/spells/function/api/spell_cooldown/load

#Spell Visuals
    scoreboard objectives add protego_spell_wheel_value dummy
    scoreboard players set @a protego_spell_wheel_value 4
    
    


#Font load
# Create scoreboard and intiialize values:
scoreboard objectives add spacefont dummy
scoreboard players set #-1 spacefont -1

# Spells
function hpww:main/field_guide/load
function hpww:main/spells/function/api/spell_cooldown/spell_definitions
data remove storage hpww:toggle_cast work
function hpww:main/spells/function/api/spell_trails/api/trail_definition_examples
scoreboard objectives add expelliarmus_wand_slot dummy
scoreboard players set @a expelliarmus_wand_slot -1
scoreboard objectives add expelliarmus_wand_age dummy
scoreboard objectives add expelliarmus_wand_spin dummy
scoreboard objectives add expelliarmus_wand_spin_frame dummy

#disenlugionent or wtv
scoreboard objectives add disillusionment_activated dummy


    #Protego
        scoreboard objectives add protego_activated dummy
        scoreboard players set @a protego_activated 0
        scoreboard objectives add protego_block_timer dummy
        scoreboard players set @a protego_block_timer 0
        scoreboard objectives add protego_q_lock dummy
        scoreboard players set @a protego_q_lock 0

    #Lumos
        scoreboard objectives add lumos_activated dummy
        scoreboard players set @a lumos_activated 0
        execute as @e[type=marker,tag=light] at @s run function hpww:main/spells/function/lumos/replace_old_block

        #Join Detection
        scoreboard objectives add Joined minecraft.custom:minecraft.leave_game

        scoreboard objectives add SelectedSlot_icon dummy
        scoreboard players set @s SelectedSlot_icon 0

#Basic Cast
scoreboard objectives add basic_cast_cooldown dummy
scoreboard players set @a basic_cast_cooldown 0
scoreboard objectives add basic_cast_lifetime dummy
scoreboard players set @a basic_cast_lifetime 0
scoreboard objectives add basic_cast_lc_cooldown dummy
scoreboard players set @s basic_cast_lc_cooldown 0
scoreboard players set @a basic_cast_icon_variant 0

scoreboard objectives add basic_cast_icon_variant dummy

scoreboard objectives add spell_uuid_0 dummy
scoreboard players set @a spell_uuid_0 0
scoreboard objectives add spell_uuid_1 dummy
scoreboard players set @a spell_uuid_1 0
scoreboard objectives add spell_uuid_2 dummy
scoreboard players set @a spell_uuid_2 0
scoreboard objectives add spell_uuid_3 dummy
scoreboard players set @a spell_uuid_3 0
execute as @a run function hpww:main/spells/function/other/store_uuid

# UUID Selector API
scoreboard objectives add hpww.api.UUID_Selector dummy
scoreboard players set @a hpww.api.UUID_Selector 0
scoreboard objectives add hpww.api.UUID0 dummy
scoreboard objectives add hpww.api.UUID1 dummy
scoreboard objectives add hpww.api.UUID2 dummy
scoreboard objectives add hpww.api.UUID3 dummy
scoreboard objectives add hpww.api.UUID_Linked dummy

execute as @a run function aj:protego/remove/entities


scoreboard objectives add spell_wheel_attack_mode dummy
scoreboard players set @a spell_wheel_attack_mode 0

function hpww:main/spells/function/api/spell_trails/private/load



#targeting API
scoreboard objectives add target.glowing dummy
 
# level
function hpww:main/spells/function/api/level/internal/load
scoreboard objectives add hpww.gray.fade dummy
scoreboard objectives add hpww.gainingXP dummy
scoreboard objectives add hpww.xp_nextlevel dummy
scoreboard objectives add hpww.total_xp_nextlevel dummy
scoreboard objectives add level.SpellWheelDraw dummy
scoreboard objectives add hpww.level_has_row dummy
scoreboard objectives add hpww.FillGlyph dummy
scoreboard objectives add hpww.NumberGlyph dummy
execute as @a unless score @s hpww.NumberGlyph matches 100.. run scoreboard players set @s hpww.NumberGlyph 101
execute as @a unless score @s hpww.FillGlyph matches 100.. run scoreboard players set @s hpww.FillGlyph 100

#Field Guid
scoreboard objectives add SettingsMenuStatus dummy
scoreboard objectives add SettingsMenu.page.main dummy
scoreboard objectives add hpww.interaction.is_being_looked_at dummy
scoreboard objectives add SettingsMenu.page.spell_wheel dummy

scoreboard objectives add hpww.fg.spell_wheel_page.drawer_page dummy
scoreboard objectives add hpww.fg.spell_wheel_page.wheel_page dummy
scoreboard objectives add hpww.fg.spell_wheel_page.notice_seen dummy
scoreboard objectives add hpww.drawer_selected_slot dummy
scoreboard objectives add hppw.field_guide.first_open_dialog dummy
tag @e[type=item_display,tag=aj.field_guide_gui.root,scores={hpww.api.UUID_Linked=1..}] add hpww.fg.page_root
tag @e[type=item_display,tag=aj.fg_spell_wheel.root,scores={hpww.api.UUID_Linked=1..}] add hpww.fg.page_root
function #hpww:field_guide/register


#bind spell api
scoreboard objectives add hpww.api.bind_spell.page dummy
scoreboard objectives add hpww.api.bind_spell.slot dummy



scoreboard objectives add hpww.start_button.interaction_pressed dummy
advancement revoke @a only hpww:first_join_mail
scoreboard objectives add diagonalley_wall dummy
scoreboard objectives add hpww.diagon_alley.rig dummy
scoreboard objectives add hpww.diagon_alley.round dummy
scoreboard objectives add hpww.diagon_alley.close_at dummy
scoreboard objectives add hpww.diagon_alley.collider dummy
schedule function hpww:main/diagon_alley/internal/collider/sweep 20t replace
schedule function hpww:main/diagon_alley/internal/hints/tick 5t replace
schedule function hpww:main/diagon_alley/internal/cleanup/loaded 20t replace

