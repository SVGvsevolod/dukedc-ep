[ [README на русском](README_ru.md) ]
# Duke it out in D.C. as the Entire Separate Episode in Duke Nukem 3D: 20th Anniv. World Tour.
Been attempting to make launch levels of **Expansion Pack Duke it out in D.C.**, which I've modified and published on Workshop, and investigating game files, found a solution by looking in `USER.CON`. Successfully *(almost)*, I made possible to launch workshop levels of the Expansion Pack as the entire separate episode. Although some issues have been discovered and would like to request assistance with this case.
# Issues been discovered so far.
* Some the Game Internal Database doesn't want to acknowledge define of another episode which leads to artifact on `Level Select` screen. After choosing Expansion Pack in Episode Selection screen moves on Level Selection screen which shows only the first level of expansion pack. If switch to different episodes on Level Selection screen, it's not possible to switch back to Expansion Pack episode. I have no idea what to do about it.
* Sound defines (`definesound`) of pistol shoot, clip inserting and ejecting gets affected. Path to sound gets invalid due to appearing parts of Expansion Packs Levels defines (`definelevelname`).

Example:

Line of Pistol Clip Insert from `USER.CON`
```
definesound INSERT_CLIP         sound\clipin.ogg        512   512   3   0   0
```
Part that gets affected
```
sound\clipi#DCL10
```
Solution I have tried is copying lines for sound defines from `USER.CON` into `DUKEDC.CON` and it worked, but it affects level name for the second level of Expansion Pack. Instead of `MEMORIAL SERVICE` something else is being shown.
* Sharks gets vanished out of existence as they get triggered by player presence. Probably somehow code for shark got affected.
* After an enemy gets shot by incinerator *(flamethrower)* particle, it vanishes out of existence. Probably the same issue as with shark.
* Getting invalid path to the map file of fourth level *(Smithsonian Terror)* due to appeared out of nowhere `L` at the end of path which leads to fail to start the level.

Example
```
../../workshop/content/434050/1117458464/DUKEDC4.mapL
```

[You can view these issues on the following video](https://youtu.be/BZOB3hesvqg).
# Installation
1. Copy contents of this repository (mostly everything except READMEs) into tge main game directory.

*(Hint: In Steam RMB on Duke Nukem 3D: 20th Anniv. World Tour then hover on `Manage` and click on `Browse local files`)*

You will be asked if you want to replace `SelectEpisode.def` choose Yes to do so, unless if You have modified this file to your needs. In this case You need to add definition for another list item to Expansion Pack episode:
```
                def Episode6Button : WidgetTemplates.MainMenuButton {
					pos: "415.000000 YYY.000000";
					labelText: "#DukeDC";
					commandsToExecute: "selectEpisode 6; gui_navforward LevelSelect";
				};
```

If You have `TILES023.ART` already then it can be ignored.

2. Launch `dukedc.cmd`. *(It adds needed lines to `GAME.CON` and `locale\english\strings.txt`)*
3. If you don't have Workshop Levels installed then [Click Here to open Workshop Levels in Steam Client](steam://openurl/https://steamcommunity.com/workshop/filedetails/?id=797664487) or [Click Here to open in Your Browser](https://steamcommunity.com/workshop/filedetails/?id=797664487) and then click on `+ Subscribe to all`.
# Uninstall
1. Remove the following line at the end in `GAME.CON`:
```
include DUKEDC.CON
```
2. Remove definition for list item to Expansion Pack episode in `def\screens\SelectEpisode.def`:
```
                def Episode6Button : WidgetTemplates.MainMenuButton {
					pos: "415.000000 YYY.000000";
					labelText: "#DukeDC";
					commandsToExecute: "selectEpisode 6; gui_navforward LevelSelect";
				};
```
