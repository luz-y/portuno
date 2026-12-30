# Run
The project has no release yet. So for now you need matching Godot Engine
version and import and run it.  
1. Download Godot Engine v4.7 
2. Download this repo as zip
3. Extract it to an empty folder (Extract to "filename" in WinRAR)
4. Extract the Godot zip file and run the .exe
5. Import the project by pressing the "Import" button on top section of
Godot project manager
6. Find the project folder and select the project.godot file inside and import
7. Open the project and press Run Project on top right corner (play button icon)
or press F5 in keyboard.

# About/Description
Platformer game where a character jumps their way to finish avoiding 
obstacles and spikes.

### Main Character
Simple mechanic and attributes. They have one life, just move and jump and
a simple goal: reach the finish line in a level without dying. Responsible for
triggering the spikes and look for jump pad collision by using ray cast for collision
consistency. 

### Level Structure
LevelRoot (Node)  
├─Player (CharacterBody2D scene)  
├─Features (TileMapLayer)  
├─Static (TileMapLayer)  
└─UI (CanvasLayer)  

### Game Flow
Upon booting the game, retrieves the data. If the data does not exist then it
will be created. Crashes when there is an error reading the save file. The main 
menu is responsible for checking unlocked levels. The Game singleton track both 
the active level and unlocked levels. UI simply use the singleton's methods. 
The level will track the state and UI will listen on state changes and behave 
accordingly. Both level scene and main menu will automatically unpause when 
entering the tree. Finishing the level will automatically pause the game.

### Level Features
- No slopes
- One way collision tiles
- Moving platforms/parts
- Jump Pad
- Water
- Lever/Activator

One way collision tile is just basic one way tile. Player can press
down key to descent. The key can cancel coyote time and falls instantly
when off the surface edge.  

The moving platform uses TileMapLayer with "Use Kinematic Bodies" turned on. All spikes
can technically attached to it with some being placed manually using Grid Snap.  

Jump Pad is basic scene (separate from tileset) with green part at the top that act as trampoline boosts jump
for player and Legged Spikes on contact. It is a standalone basic scene for simple operation on the entities and 
do not require tile map complex operation in the said entities code.

Water is a tile that allows swimming (switches movement mode) for player. 
Kills any spike. 

Lever/Activator is a simple scene that triggers an action on a map.

### Spikes
Responsible for level hazard and killing the player. The killing code is
performed in the spike, so the player should only focus on moving and jumping.
Spike enemy ideas:
1. Static Spike
2. Falling Spike
3. Retractable Spike
4. Spike Shooter
5. Homing Spike
6. "Spike" Mine
7. Legged Spike
8. Ghost Spike
9. Sir Spiker (Boss)

Static Spike: Normal spike. Part of the tiles. Lives in Spikes TileMapLayer.  

Falling Spike: A spike that falls to the ground. Triggered when player's upward
raycast hits them. Placed on walls or ceiling to work. Not functioning once it hits a ground.  

Retractable Spike: Periodically retracts and protracts from surface. The duration for both 
retracting and protracting are strictly a second using a singleton Timer node. 
This is to prevent desyncronization when some spikes have different duration and timing due to
floating point error and other quirks. The state of the spike is editable and compatible 
with moving platform. Collision is always active and when protracting, it checks whether player is 
inside it hitbox during retracted stage and has not left yet. 
Kills if do when its protracting.  

Spike Shooter: A static cannon that shoots spikes. Both projectile speed and
rate of fire are fixed. Fires 1 per second with projectile travels ~250px/s.

Homing Spike: A proximity triggered spike. Fixed rotation speed and acceleration. 
Will home towards player and destroys itself upon contact on any objects that are not
spikes.  

"Spike" Mine: A landmine shaped like spike. Proximity triggered like 
homing spike and fixed detonation time (half a second, 5 beeps) and explode.  

Legged Spike: Proximity triggered sentient spike. Not smart enough to avoid obstacles. 
Will drown to death, fall to their death and running into a wall. 
Unable to jump because of the short legs but has same jump height as player
if they stand on jump pad. Follows player.  

Ghost Spike: Proximity triggered floating spike. 
Does not kill player but temporarily blinds them (and bonus jumpscare). Phase through
everything.  

Sir Spiker: The boss. Larger than usual.  

## Credits
- 
