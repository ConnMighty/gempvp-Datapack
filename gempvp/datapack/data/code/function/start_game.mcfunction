scoreboard players set @a drop_cooldown 40
scoreboard players reset @a left_to_drop
execute as @a[tag=!no] at @s run function code:join_game
kill @e[type=item]

scoreboard players set $started_game_this_tick_bool var 1