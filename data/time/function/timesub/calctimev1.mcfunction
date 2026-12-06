scoreboard objectives add hscalc dummy

scoreboard players set .9817 hscalc 9817
scoreboard players set .2487 hscalc 2487
scoreboard players set .3600000 hscalc 3600000
scoreboard players set .600000 hscalc 600000
scoreboard players set .60000 hscalc 60000

scoreboard players set .10 hscalc 10
scoreboard players set .100 hscalc 100
scoreboard players set .1000 hscalc 1000
scoreboard players set .10000 hscalc 10000
scoreboard players set .100000 hscalc 100000

$scoreboard players set .mapid hscalc $(map_id)

$scoreboard players set .time hscalc $(time)

#Convert to hmmsss
scoreboard players operation .h hscalc = .time hscalc
scoreboard players operation .h hscalc /= .3600000 hscalc

scoreboard players operation .tm hscalc = .time hscalc
scoreboard players operation .tm hscalc %= .3600000 hscalc
scoreboard players operation .tm hscalc /= .600000 hscalc

scoreboard players operation .m hscalc = .time hscalc
scoreboard players operation .m hscalc %= .600000 hscalc
scoreboard players operation .m hscalc /= .60000 hscalc

scoreboard players operation .ts hscalc = .time hscalc
scoreboard players operation .ts hscalc %= .60000 hscalc
scoreboard players operation .ts hscalc /= .10000 hscalc

scoreboard players operation .s hscalc = .time hscalc
scoreboard players operation .s hscalc %= .10000 hscalc
scoreboard players operation .s hscalc /= .1000 hscalc

scoreboard players operation .tenth hscalc = .time hscalc
scoreboard players operation .tenth hscalc %= .1000 hscalc
scoreboard players operation .tenth hscalc /= .100 hscalc

#Convert To Time Code
scoreboard players set .timecode hscalc 0
scoreboard players set .temp hscalc 0

scoreboard players operation .temp hscalc = .h hscalc
scoreboard players operation .temp hscalc *= .100000 hscalc
scoreboard players operation .timecode hscalc += .temp hscalc

scoreboard players operation .temp hscalc = .tm hscalc
scoreboard players operation .temp hscalc *= .10000 hscalc
scoreboard players operation .timecode hscalc += .temp hscalc

scoreboard players operation .temp hscalc = .m hscalc
scoreboard players operation .temp hscalc *= .1000 hscalc
scoreboard players operation .timecode hscalc += .temp hscalc

scoreboard players operation .temp hscalc = .ts hscalc
scoreboard players operation .temp hscalc *= .100 hscalc
scoreboard players operation .timecode hscalc += .temp hscalc

scoreboard players operation .temp hscalc = .s hscalc
scoreboard players operation .temp hscalc *= .10 hscalc
scoreboard players operation .timecode hscalc += .temp hscalc

scoreboard players operation .temp hscalc = .tenth hscalc
scoreboard players operation .timecode hscalc += .temp hscalc

#Add special code
scoreboard players operation .temp hscalc = .mapid hscalc
scoreboard players operation .temp hscalc *= .2487 hscalc

scoreboard players operation .mapid hscalc *= .9817 hscalc

scoreboard players operation .timecode hscalc += .temp hscalc

#Set data
data modify storage timer:timesub calctemp set value {"cmap": 0, "ctime": 0}
execute store result storage timer:timesub calctemp.ctime int 1 run scoreboard players get .timecode hscalc
execute store result storage timer:timesub calctemp.cmap int 1 run scoreboard players get .mapid hscalc

function time:timesub/displaylinkv1 with storage timer:timesub calctemp