playsound entity.lightning_bolt.impact master @a ~ ~ ~ .5
playsound entity.lightning_bolt.thunder master @a ~ ~ ~ .3
clear @s emerald
clear @s turtle_scute
tag @s remove playing
gamemode spectator @s
tellraw @a [{color:gold,selector:"@s"},{color:red,text:" ran out of emeralds and died!"}]
scoreboard players reset @s left_to_drop
tag @s add needs_spread
kill @s
