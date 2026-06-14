# Enduro Godot

Faithful pixel-art remake of the 1983 Atari 2600 game Enduro, built in Godot 4 (GDScript). Player drives a car, passes a quota of enemy cars each day to survive.

## Language

**Day**:
One full cycle of the time-of-day progression (Dawn → Day → Dusk → Night → Snow). Player must pass a quota of Enemy Cars before the day ends to continue.
_Avoid_: Level, stage, round

**Condition**:
The current time-of-day state within a Day. One of five values: Dawn, Day, Dusk, Night, Snow. Determines road palette, sky color, and visibility.
_Avoid_: Weather, environment, time, phase

**Quota**:
The number of Enemy Cars the player must pass in a single Day to advance. Day 1 = 200, increases by 100 each Day.
_Avoid_: Goal, target, requirement

**Enemy Car**:
A traffic car controlled by the game that spawns at the top of the screen and scrolls downward. Player passes it by moving ahead of it.
_Avoid_: NPC, obstacle, traffic, opponent

**Pass**:
The act of the player's car moving fully ahead of an Enemy Car. Increments the pass counter toward the Quota.
_Avoid_: Overtake, score (score is a separate concept)

**Crash**:
Collision between the Player Car and an Enemy Car. Results in a Spinout.
_Avoid_: Hit, collision, accident

**Spinout**:
The crash recovery state: brief animation, speed reset to minimum, short invincibility period. Not a life lost.
_Avoid_: Death, respawn, penalty

**Player Car**:
The single car controlled by the player. Moves left/right and controls throttle. Always near the bottom of the screen.
_Avoid_: Hero, avatar, vehicle

**Scroll Speed**:
The rate at which the road and Enemy Cars move down the screen. Determined by the Player Car's current speed.
_Avoid_: Game speed, road speed

**High Score**:
The best result across all sessions, persisted locally. Measured in Days survived and total cars passed.
_Avoid_: Leaderboard, best score
