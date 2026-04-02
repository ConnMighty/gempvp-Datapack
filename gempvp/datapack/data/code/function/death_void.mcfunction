playsound entity.lightning_bolt.impact master @a ~ ~ ~ .5
playsound entity.lightning_bolt.thunder master @a ~ ~ ~ .3
clear @s emerald
clear @s turtle_scute
tag @s remove playing
gamemode spectator @s
tellraw @a [{color:gold,selector:"@s"},{color:red,text:" got knocked off!"}]
scoreboard players reset @s left_to_drop
tag @s add needs_spread

tag @s add dontdoittwice
kill @s
