# reset the bool
scoreboard players set $started_game_this_tick_bool var 0

# count the players
scoreboard players reset $countplayers var
execute as @a[tag=playing] run scoreboard players add $countplayers var 1

scoreboard players reset $countALLplayers var
execute as @a[tag=!no] run scoreboard players add $countALLplayers var 1

# boom blocks
execute as @a[tag=playing,tag=!dontwindcharge] at @s if block ~ ~-1 ~ green_glazed_terracotta align y run summon wind_charge ~ ~ ~ {Motion:[0,-.01,0]}
execute as @a[tag=playing,tag=!dontwindcharge] at @s if block ~ ~-1 ~ green_glazed_terracotta run tag @s add dontwindcharge
execute as @a at @s if block ~ ~-1 ~ air run tag @s remove dontwindcharge
#summon minecraft:creeper ~ ~-1 ~ {NoGravity:true,ExplosionRadius:-1,ignited:true,NoAI:true,Invulnerable:true,Silent:true}

# invicibility
scoreboard players remove @e invincible_timer 1

execute as @a[scores={invincible_timer=1..}] run title @s actionbar [{color:green,text:"Invincible for "},{score:{name:"@s",objective:"invincible_timer"}}," ticks!"]
execute if score $countALLplayers var matches 2.. run title @a[scores={invincible_timer=..0}] actionbar ""

# qol
effect give @a saturation 1 255 true
team join green @a[tag=!no]
team join no @a[tag=no]

execute as @a[tag=!dontdoittwice,tag=playing] at @s if entity @s[y=50,dy=5] run function code:death_void
execute as @a[tag=dontdoittwice] at @s unless entity @s[y=50,dy=5] run tag @s remove dontdoittwice
execute as @e[type=item] at @s if entity @s[y=50,dy=5] run kill @s

execute unless score $countALLplayers var matches 2.. run title @a actionbar {color:red,text:"At least two players needed to start a game!"}

# toggle playing
scoreboard players enable @a toggle_playing
execute as @a[scores={toggle_playing=1..},tag=!no] run tag @s add getting_no
execute as @a[scores={toggle_playing=1..},tag=no] run tag @s add getting_no_no

tag @a[tag=getting_no] add no
execute as @a[tag=getting_no] at @s run playsound ui.button.click master @s ~ ~ ~
tellraw @a[tag=getting_no] {italic:true,color:yellow,text:"You are no longer playing!"}

tag @a[tag=getting_no_no] remove no
execute as @a[tag=getting_no_no] at @s run playsound ui.button.click master @s ~ ~ ~
tellraw @a[tag=getting_no_no] {italic:true,color:yellow,text:"You are now playing!"}

scoreboard players reset @a[scores={toggle_playing=1..}] toggle_playing
tag @a remove getting_no
tag @a remove getting_no_no

tag @a[tag=no,name=!ConnMighty] remove playing
clear @a[tag=no,name=!ConnMighty]
gamemode spectator @a[tag=no,name=!ConnMighty]

# start game if there's enough players, but all players are in gmsp
execute if score $countALLplayers var matches 2.. unless score $countplayers var matches 1.. run function code:start_game

# winning
execute if score $countALLplayers var matches 2.. unless score $countplayers var matches 2.. unless score $started_game_this_tick_bool var matches 1 run function code:won

# clear and spectator
execute unless score $countALLplayers var matches 2.. run kill @e[type=item]
execute unless score $countALLplayers var matches 2.. run clear @a[tag=!no]
execute unless score $countALLplayers var matches 2.. run tag @a[tag=!no] remove playing
execute unless score $countALLplayers var matches 2.. run gamemode spectator @a[tag=!no]
execute as @a[gamemode=!spectator,tag=!playing,tag=!no] run clear @s
execute as @a[gamemode=!spectator,tag=!playing,tag=!no] run gamemode spectator @s

# starting emeralds
execute as @a[tag=needs_emeralds] run function code:give_starting_emeralds

# spreadplayers
execute as @a[tag=needs_spread] at @s if block ~ ~-1 ~ grass_block run spreadplayers 0 0 0 100 false @s
execute as @a[tag=needs_spread] at @s if block ~ ~-1 ~ grass_block run tag @s remove needs_spread

# drop emeralds
scoreboard players reset @a[scores={drop_cooldown=20..}] left_to_drop
scoreboard players remove @a drop_cooldown 1
execute as @a[scores={drop_cooldown=..0,left_to_drop=1..}] at @s run function code:drop

execute as @e[type=item,nbt={Item:{id:"minecraft:emerald"}}] store result score @s shine_rng run random value 1..20
execute as @e[type=item,nbt={Item:{id:"minecraft:emerald"}},scores={shine_rng=1}] at @s run particle wax_off ~ ~.4 ~ .03 .03 .03 2 1 force @a

# die on hit when out of emeralds
execute as @a[tag=playing,scores={invincible_timer=..0}] unless data entity @s {Health:20.0f} unless items entity @s container.* emerald run function code:death

# fix pickup priority
execute as @e[type=item,nbt={Item:{id:"minecraft:emerald"}}] run data modify entity @s PickupDelay set value 100

execute as @e[type=item,nbt={Item:{id:"minecraft:emerald"}},scores={invincible_timer=..0}] at @s if entity @p[distance=..1,limit=1] run function code:give_myself

execute as @e[type=item,nbt={Item:{id:"minecraft:emerald"}},tag=!emerald_got_timered] run scoreboard players set @s invincible_timer 25
execute as @e[type=item,nbt={Item:{id:"minecraft:emerald"}},tag=!emerald_got_timered] run tag @s add emerald_got_timered

# melted emerald
scoreboard players add @e[type=item,nbt={Item:{id:"minecraft:turtle_scute"}}] meltwait 1
execute as @e[type=item,nbt={Item:{id:"minecraft:turtle_scute"}},scores={meltwait=3..}] at @s run function code:melt

# explode on hit
execute as @a[tag=playing,scores={invincible_timer=..0,drop_cooldown=..20}] if items entity @s container.* emerald unless data entity @s {Health:20.0f} run function code:explode

execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{needsfling:true}}}}] run data modify entity @s Motion[1] set value .5
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{needsfling:true}}}}] run data remove entity @s Item.components."minecraft:custom_data"

# beam
execute as @e[type=marker,tag=new_beam] at @s at @p run tp @s ~ ~1.5 ~ ~ ~
execute as @e[type=marker,tag=new_beam] at @s run tp @s ^ ^ ^1.5
tag @e[type=marker,tag=new_beam] remove new_beam
execute as @e[type=marker,tag=beam] at @s unless entity @p[distance=..40] run kill @s
execute as @e[type=marker,tag=beam] at @s run tp @s ^ ^ ^.75
execute as @e[type=marker,tag=beam] at @s run particle dust{color:5897290,scale:1} ~ ~ ~ .03 .03 .03 0 2 force @a
execute as @e[type=marker,tag=beam] at @s run damage @n[distance=..1,tag=playing] 1
execute as @e[type=marker,tag=beam] at @s if entity @n[distance=..1,tag=playing] run particle dust{color:16534090,scale:1} ~ ~ ~ .1 .1 .1 0 10 force @a
execute as @e[type=marker,tag=beam] at @s if entity @n[distance=..1,tag=playing] run kill @s
execute as @e[type=marker,tag=beam] at @s positioned ~ ~-1.5 ~ run damage @n[distance=..1,tag=playing] 1
execute as @e[type=marker,tag=beam] at @s positioned ~ ~-1.5 ~ if entity @n[distance=..1,tag=playing] run particle dust{color:16534090,scale:1} ~ ~1.5 ~ .1 .1 .1 0 10 force @a
execute as @e[type=marker,tag=beam] at @s positioned ~ ~-1.5 ~ if entity @n[distance=..1,tag=playing] run kill @s

