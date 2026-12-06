#Create Scoreboard
scoreboard objectives add hscalc dummy

#Constants
scoreboard players set 36000 hscalc 36000
scoreboard players set 6000 hscalc 6000
scoreboard players set 600 hscalc 600
scoreboard players set 10 hscalc 10
scoreboard players set 10^2 hscalc 100
scoreboard players set 10^3 hscalc 1000
scoreboard players set 10^4 hscalc 10000
scoreboard players set 10^5 hscalc 100000

#Get Data
$scoreboard players set mapid hscalc $(map_id)
$scoreboard players set time hscalc $(time)
scoreboard players operation time hscalc /= 10^2 hscalc

#Convert to hmmsss
scoreboard players operation h hscalc = time hscalc
scoreboard players operation h hscalc /= 36000 hscalc

scoreboard players operation tm hscalc = time hscalc
scoreboard players operation tm hscalc %= 36000 hscalc
scoreboard players operation tm hscalc /= 6000 hscalc

scoreboard players operation m hscalc = time hscalc
scoreboard players operation m hscalc %= 6000 hscalc
scoreboard players operation m hscalc /= 600 hscalc

scoreboard players operation ts hscalc = time hscalc
scoreboard players operation ts hscalc %= 600 hscalc
scoreboard players operation ts hscalc /= 10^2 hscalc

scoreboard players operation s hscalc = time hscalc
scoreboard players operation s hscalc %= 10^2 hscalc
scoreboard players operation s hscalc /= 10 hscalc

scoreboard players operation tenth hscalc = time hscalc
scoreboard players operation tenth hscalc %= 10 hscalc

#Calculate Time Code (hmmsss format)
scoreboard players operation temp hscalc = h hscalc
scoreboard players operation temp hscalc *= 10^5 hscalc
scoreboard players operation timecode hscalc += temp hscalc

scoreboard players operation temp hscalc = tm hscalc
scoreboard players operation temp hscalc *= 10^4 hscalc
scoreboard players operation timecode hscalc += temp hscalc

scoreboard players operation temp hscalc = m hscalc
scoreboard players operation temp hscalc *= 10^3 hscalc
scoreboard players operation timecode hscalc += temp hscalc

scoreboard players operation temp hscalc = ts hscalc
scoreboard players operation temp hscalc *= 10^2 hscalc
scoreboard players operation timecode hscalc += temp hscalc

scoreboard players operation temp hscalc = s hscalc
scoreboard players operation temp hscalc *= 10 hscalc
scoreboard players operation timecode hscalc += temp hscalc

scoreboard players operation temp hscalc = tenth hscalc
scoreboard players operation timecode hscalc += temp hscalc

#tellraw @a [{text:"timecode: "}, {score:{name:"timecode", objective:"hscalc"}}]

#Do Multiplication
execute store result storage timer:timesub BigMultiply.a int 1 run scoreboard players get timecode hscalc
execute store result storage timer:timesub BigMultiply.b int 113 run scoreboard players get mapid hscalc

function time:math/bigmultiply with storage timer:timesub BigMultiply

#Add Noise Value
data modify storage timer:timesub BigAdd.a set from storage timer:timesub BigMultiply.rlow
execute store result storage timer:timesub BigAdd.b int 2487 run scoreboard players get mapid hscalc

function time:math/bigadd with storage timer:timesub BigAdd

#Finishing Touches
execute store result score timecodeh hscalc run data get storage timer:timesub BigMultiply.rhigh 1
execute store result score timecodel hscalc run data get storage timer:timesub BigAdd.rl 1

execute store result score addtemp hscalc run data get storage timer:timesub BigAdd.rh 1
scoreboard players operation timecodeh hscalc += addtemp hscalc
scoreboard players operation timecodeh hscalc += 10^3 hscalc
scoreboard players operation timecodeh hscalc += 10^3 hscalc

#tellraw @a [{text:"h: "}, {score:{name:"timecodeh", objective:"hscalc"}}]
#tellraw @a [{text:"l: "}, {score:{name:"timecodel", objective:"hscalc"}}]

#Display Links
execute store result storage timer:timesub calctemp.mapcode int 9817 run scoreboard players get mapid hscalc
execute store result storage timer:timesub calctemp.timecodeh int 1 run scoreboard players get timecodeh hscalc
execute store result storage timer:timesub calctemp.timecodel int 1 run scoreboard players get timecodel hscalc

function time:timesub/displaylinkv2 with storage timer:timesub calctemp

#Reset Everything!
scoreboard objectives remove hscalc
data remove storage timer:timesub calctemp