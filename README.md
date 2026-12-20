# Lab Escape

View on [itch.io](https://iacoposchianchi.itch.io/lab-escape)

Lab Escape is a sci-fi platformer developed with Godot 3 in 2022/2023, where the player navigates a research facility, overcoming obstacles and fighting enemies/bosses to escape the lab.

## Screenshots
<img width="50%" alt="Level screenshot" src="https://github.com/user-attachments/assets/1782b7cb-4325-4767-9039-6e8eef616c11" />
<img width="50%" alt="Boss fight screenshot" src="https://github.com/user-attachments/assets/ae744c4b-be6d-4daf-9eb3-2659dd3cdf7a" />


## Mechanics

- **Movement:** The player moves like in a typical platformer. There are double-jumps that feel "floatier" to give users more time to use lasers in mid-air. The player can also dash to avoid enemies and make larger jumps.
- **Combat:** The player has a laser (lower damage) and melee laser sword (higher damage).
- **Obstacles and enemies:** The main obstacles are acid pools, while there are multiple different types of enemies, each shooting lasers. One remains fixed on walls/floor/ceilings, others can move on the ground, and another flies. Each has its own damage and health.
- **Interactions:** Players collect energy (currency used for upgrades) and batteries to regenerate health. The player also interacts with levitation pads.
- **Progression:** There are 11 levels, getting larger and more difficult. There are also 2 boss battles. With the energy (currency) collected, players can buy upgrades to recharging speed, laser/sword damage, and buy the invisibility upgrade, which provides temporary invisibility.

### Bosses

Lab Escape as two bosses:

**Boss 1**
This simpler boss has a damageable eye, shoots lasers, and spawns flying minion enemies.

**Boss 2 (final boss)**
This boss has a timer-based state machine to alternate between stationary and moving attack phases, controlling collision and animation behavior. It consists of four independently damageable arms, each of which must be destroyed to defeat it.

## Limitations & areas for improvement

_Enemy/boss behavior:_ Some behavior is fairly basic from enemies. For example, the first boss' minions fly straight toward the player without pathfinding, and the final boss has fixed time durations for states. Also, moving enemies stay on their platforms. Adding pathfinding, jumping, and more complex states for enemies/bosses would improve the combat.

_Limited enemy variety:_ There are only 4 types of enemies, so adding different types with new mechanics would improve the variety.

_Levels:_ There are currently 11 levels and 2 boss fights. More levels would give more opportunities for unique levels, bosses, and enemies.

## Attributions

**Assets**

- Level decorations and the tileset come from [Foozle](https://foozlecc.itch.io/sci-fi-lab-tileset-decor-traps). The rest of the assets, including characters, were custom-made.
- Silkscreen font by Jason Kottke (SIL OFL 1.1).

**Music**

- "Fourth Sector" by Eric Matyas, https://soundimage.org/
- "Sector Off Limits (Looping)" by Eric Matyas, https://soundimage.org/

**Sound Effects**

- "Emergency Alarm with Reverb" by Rvgerxini (CC0).
- "UI_sci fi sound" by andy12w12w (Pixabay Content License).
- "Coin pickup" by freesound_community (Pixabay Content License).
