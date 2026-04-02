execute as @p[tag=playing] at @s run particle totem_of_undying ~ ~2 ~ 1 1 1 .1 50 force @a
execute at @p[tag=playing] run playsound entity.player.levelup master @s ~ ~ ~ .5
execute as @p[tag=playing] run tellraw @a [{color:green,selector:"@s"}," won!"]
scoreboard players add @p[tag=playing] wins 1
function code:start_game
