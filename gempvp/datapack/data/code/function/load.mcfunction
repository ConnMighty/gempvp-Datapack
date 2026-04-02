gamerule doMobSpawning false
gamerule mobGriefing false
gamerule doFireTick false
gamerule doImmediateRespawn true
gamerule locatorBar false
gamerule announceAdvancements false
gamerule showDeathMessages false
setworldspawn 0 62 0

scoreboard objectives add left_to_drop dummy
scoreboard objectives add drop_cooldown dummy
scoreboard objectives add meltwait dummy
scoreboard objectives add invincible_timer dummy
scoreboard objectives add var dummy
scoreboard objectives add shine_rng dummy
scoreboard objectives add wins dummy
scoreboard objectives setdisplay below_name wins
scoreboard objectives setdisplay list wins

scoreboard objectives add toggle_playing trigger

team add green
team modify green color green

team add no
team modify no color gray
team modify no prefix [{color:"dark_aqua",text:"not playing"},{color:dark_gray,text:" | "}]

tellraw @a { "color": "#00FF00", "text": "The Code is Lode"}
