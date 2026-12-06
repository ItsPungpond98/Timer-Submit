# Timer Submit Data Pack
This is ItsPungpond98's datapack for handling timers and generating time submission links.

> [!NOTE]
> This datapack uses the `/stopwatch` command, so
> - The timer cannot be changed or paused
> - Everyone shares the same timer

## How to use it
### Reserved Objectives:
Please do not use these objectives in your maps.<br>
`timer, hscalc, big_multiply, big_add`

### Reserved Storage:
Please do not modify these storages in your maps.<br>
`timer:timesub, timer:timervalue`

## Timer
1. The `timer` objective is reserved
2. Run the following command on repeat when you want to use the timer.
```mcfunction
function time:time/timer
```
3. Use the data from the storage `timer:timervalue` to do stuff as json or pull the data from the timer scoreboard directly.
4. Run the following command to reset the timer back to zero. (It'll continue to count up from zero.)
```mcfunction
function time:time/reset
```

## Time Submission Link
1. The `hscalc, big_multiply, big_add` objectives are reserved
2. Run the following command:
```mcfunction
function time:timesub/gen {"v": #version, "map_id": #map_id, "time": #time}
```
- `#version` is the time submission link version.
- `#map_id` is the unique number id of a map.
- `#time` is the player's time in ms.

> [!IMPORTANT]
> Times less than 40.0 seconds will be considered an invalid run since the map definitely takes more time to beat than that.

| Version | Example Time Code |
|---------|-------------------|
| 1 | 2195740065245 |
| 2 | 2219574200123456789 |

3. Receive your link!
