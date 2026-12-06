# Stopwatch Timer
execute unless score time timer matches -2147483648..2147483647 run stopwatch restart timer
execute store result score time timer run stopwatch query minecraft:timer 1000

#Calculate Data into a readable time
function time:time/calc