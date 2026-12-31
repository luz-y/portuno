Project Codename: portuno  
Project Owner: Xaverio  
Date of Creation: 07/11/2026  
Game Engine/Version: Godot 4.7.2.stable  
Project Title: -  

## WARNING!
- Do not put spike tile with spike type "2" (Falling Spike) on the ground 
as they are meant to be placed on walls and ceiling. If you do so then it acts
like a Static Spike.

## Note
- The spike cannon is harmless and player is safe standing inside it.
- The moving platform design is unclear.
- Certain spikes require to be placed as individual scenes manually without tile
map to edit the export variables.
- Spike mines sprite is dark for temporary for audio placeholder.
- Spike mines have CollisionShape2D node only for visual debug.
- Loading screen shows up below the level UI for now.
- Game lacks audio.

## To Do
- Refine tile set. Find way to avoid accidental putting tiles to wrong layer
- Make and plan levels and get playtesters

### Spike Tiles and Entities
The numbers represent type ID:  
1. Static Spike
2. Falling Spike: Must be placed on walls and ceiling
3. Homing Spike
4. "Spike" Mine
5. Legged Spike
6. Ghost Spike

The numbers represent spike entities ID:
(Based on scene collection's scene ID in the TileSet)  
1. Falling Spike
2. Retractable Spike
3. Spike Shooter (Projectile not accessible)
4. Homing Spike
5. "Spike" Mine
6. Legged Spike
7. Ghost Spike

### Level Plan
- 1: Basic movement and coyote time explain
- 2-4: Hazard like falling to void and Static Spike
- 5-7: Slabs and Jump pads
- 8-10: Falling Spike
- 11-13: Moving Parts
- 14-16: Retractable Spike
- 17-20: Spike Shooter
- 20-23: Homing Spike
- 22-25: "Spike" Mine
- 26-29: Water
- 30: Water disappear
- 31-33: Legged Spike
- 34-35: Water appears
- 39-40: Ghost Spike
- 41-44: Subtle Boss hint
- 45: Half Boss reveal
- 46-49: Normal with all introduced features
- 50: Boss fight
