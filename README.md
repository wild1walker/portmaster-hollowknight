# Hollow Knight for PortMaster

A port of **Hollow Knight** to Linux handhelds with [PortMaster](https://portmaster.games/).

> **Latest test release: 2026.11.19** ([Releases](https://github.com/wild1walker/portmaster-hollowknight/releases)).
> Tested on an Anbernic RG34XX-SP (Knulli and muOS) and a BattleXP G350 (dArkOS, the RK3326 chip of
> the R36S family). The setup that converts your copy has run end to end on the RG34XX-SP with
> Knulli; the other two ran a copy converted there. Knifethrower reports it playable on an
> Anbernic RG552 with AmberELEC (a 1920x1152 screen: King's Pass at about 11 fps with the full
> picture, before the port's speed options reached bigger handhelds). Please report how far it gets on yours.

- **You need your own copy of the game.** This project contains **no game files**, and its
  releases don't either. You bring the Linux version, from GOG or Steam; the port converts it for the handheld
  the first time you start it.
- **How it runs:** Hollow Knight is made with Unity. The
  [portmaster-unity](https://github.com/wild1walker/portmaster-unity) tools run Unity's Android
  player directly on the handheld's Linux, with no Android and no emulator. The same tools run
  [Cuphead](https://github.com/wild1walker/portmaster-cuphead) at close to 60 frames per second.
- **It plays like the original.** The port gives a little of the picture for speed on every
  handheld, never anything of the game play (below, "The picture").

## What it needs

| | |
|---|---|
| **A handheld** | One that runs PortMaster, with OpenGL ES 3 and a 64-bit ARM (aarch64) system. The port is 64-bit only: it needs no 32-bit (armhf) libraries (below, "64-bit only"). Tested on an Anbernic RG34XX-SP and a BattleXP G350 (1 GB of RAM or less each); handhelds with more get the same options (below, "The picture"). |
| **The game** | Hollow Knight for **Linux**, from **GOG** (its `.sh` installer as downloaded, no need to rename it, or the installed game folder) or **Steam** (the Linux game folder: below). GOG's 1.5.12620 is the version tested here; testers report Steam's current Linux files working too (2026-11-09). Both are Unity 6000.0.61f1, which the setup checks. |
| **Free space and time** | About 15.5 GB free on the card when you start from GOG's installer (the setup checks this before unpacking it), about 8 GB from the installed game folder, about 4 GB once it is done. The setup runs once, on the first launch: about 45 minutes on an RG34XX-SP with Knulli (2026-11-02), plus about ten minutes for the cinematics on handhelds whose video engine the port cannot use (below). |

**Steam's Linux files, from any PC with Steam** (Windows and macOS too): open Steam's console (type
`steam://open/console` into a web browser's address bar, or Windows' Run box), enter
`download_depot 367520 367523` and wait for Steam to say where it put the files (about 1 GB to download,
in Steam's folder under `steamapps/content/app_367520/depot_367523`). Copy everything in that folder
(`hollow_knight_Data`, `hollow_knight.x86_64`, `UnityPlayer.so` and the rest) into
`ports/hollowknight/gamedata/`. On Linux or a Steam Deck, install the game and copy its folder
(`steamapps/common/Hollow Knight`) instead. The Mac and Windows versions are not used.

## 64-bit only

The port is 64-bit (aarch64) only: Unity's 64-bit player, with the game's own code run by Unity's Mono for
64-bit ARM, which the release ships. Releases up to 2026.11.19 also had a 32-bit build, for systems with
32-bit (armhf) libraries; it is gone, and the port needs nothing 32-bit any more. Nothing is compiled on the
handheld and nothing is downloaded. The game goes into `ports/hollowknight/arm64/` (the saves:
`ports/hollowknight/arm64/data/`).

**Coming from a 32-bit install** (a game that a release up to 2026.11.19 set up on a handheld with 32-bit
libraries: `ports/hollowknight/.setup_done` is there, `.setup_done64` is not): install the new release over
it, put your copy of the game in `ports/hollowknight/gamedata/` again (the first setup used it up) and launch.
The 64-bit setup runs once, as on a first launch (the same questions, the same time); without the game's
files the launcher says that it needs them. With them there, the launcher first removes the 32-bit build's
game files, which this release cannot run (about 1.9 GB: `HollowKnight.apk`, `lib/`, `assets/`,
`Game_Data/`), so the card needs no more room than a first setup. Your saves are kept: `data/`, the 32-bit
build's saves, stays where it is, and when the 64-bit game first starts the launcher copies them once into
`arm64/data/`. Your own lines in `port.env` go with any new release (the zip brings its own). A 64-bit build
that an earlier release set up goes on as it is.

Tested 2026-11-22 on a BattleXP G350 (dArkOS, started from its menu): release 2026.11.19 set up there (the
32-bit build: 54 minutes, 1884 MB) and played from a save in City of Tears, then this release installed
over it. A launch without the game's files shows the setup's "Put Hollow Knight for Linux ... in
ports/hollowknight/gamedata" and then "This release of Hollow Knight is 64-bit only ... Your saves are
kept". With the game's files in `gamedata/` again the 64-bit setup took 54 minutes (1949 MB), the save and
the settings came over byte for byte, and the same save played at 37 fps there (the 32-bit build: 39), the
game holding 599 MB.

Tested 2026-11-21: set up from the game's files on an RG34XX-SP with Knulli in 40 minutes (1857 MB installed), then
played from a test save: 59.4 fps on average there, 60.0 with muOS, the game holding about 563 MB. Not yet run
on a TrimUI handheld itself.

## Status

| Step | State |
|---|---|
| Read the game's files and find its Unity version | Done (Unity 6, Mono scripting) |
| Get Unity's matching Android player | Done: the release ships a donor (a small game of pong built with Unity 6000.0.61f1, whose APK carries the player: the same 75 files Unity's installer has); the setup never downloads anything, no Wi-Fi. Nothing of Unity's is in this repository |
| Convert the shaders for the handheld's GPU | Done |
| Convert the textures so they fit in 1 GB of memory | Done (re-encoded in a format the handheld's GPU reads, at 0.375 of their size in ASTC 6x6 blocks, the text at full size: below) |
| Pack the game for the player | Done |
| First start in an emulated handheld | Done: menus, the opening cinematics and the first area (King's Pass) all work |
| Controls | Done: Hollow Knight's own controls by position, the prompts in the letters printed on the handheld (see below) |
| Saves | Done: Quit to Menu saves, and the save loads again (on a real handheld) |
| Tests on real handhelds | RG34XX-SP with Knulli: first launch to King's Pass, 30 minutes with steady memory. Walking and fighting with the 1 GB options of 2026.11.08 (below, "The picture") and the picture filling the screen, 2026-11-08, frames per second: Colosseum of Fools, Mantis Village and Dirtmouth 59.5, Kingdom's Edge 58, Deepnest 57, Crystal Peak 56, Queen's Gardens 54 - 55, City of Tears 53 - 57, Greenpath 52 - 54; boss fights from the Hall of Gods 52 - 59. The same handheld with muOS: Greenpath 55 - 56. BattleXP G350 with dArkOS: Greenpath 30 - 33, the other areas 35 - 45, Mantis Lords 36. Anbernic RG552 with AmberELEC (reported by Knifethrower, 2026-11-08): playable; at the screen's full 1920x1152 with the full blur (4 GB: none of the small-handheld options) the title 44 - 50 fps, King's Pass about 11, loads about 5 s of black as on the handhelds above |
| The setup on the handheld (converting your copy there) | Done on the RG34XX-SP with Knulli: about 45 minutes from GOG's installer (2026-11-02). Rehearsed before in an arm64 container with 1 GB of memory (32 minutes, 3.9 GB installed) |
| Test releases | The first 2026.10.25; 2026.11.09.4 the first with the 64-bit build; 2026.11.12 every handheld gets the speed options, readable text, ASTC 6x6; the latest 2026.11.19 (the light around the Knight at full size, the launcher as submitted to PortMaster) |

On every handheld the game's sprites reach the graphics chip by a faster path that draws the same
picture (ua_host's layers in `port.env`: Unity's moving sprites in one buffer drawn in place, its
buffers reused, the lit sprites without the lighting step their always-off light would add); a
press can reach the screen up to one frame later than without them.

The game's background flip-books (crowds, pulsing blobs, waterfalls, lamp bugs) are shown by a small
stand-in instead of Unity's whole animation pipeline (`UA_FLIPBOOK` in `port.env`, the list in
`flipbooks.txt`): the same pictures at the same speed, about one in 5,000 shown a frame (1/60 s) early or
late. Arenas full of them gain most (Broken Vessel's 48 -> 55 fps). Grass, cords, vines and
Deepnest's mushrooms that move only when you touch them are left still while nothing touches them,
and move exactly as before. The game itself is untouched; set `UA_FLIPBOOK=` (empty) in `port.env`
to turn it off.

**The picture fills the screen** on 4:3 (640x480) and 3:2 (720x480) handhelds instead of having
black bars above and below. Hollow Knight already does this itself on 16:10 screens by showing a
little more above and below; the port carries the game's own rule down to these screens. You see
the same width as on a 16:9 screen and a little more above and below; the HUD stays in the top
corner. The setup asks (from 2026.11.09.4; not on 16:9 and 16:10 screens); to change it later, put `fill` or `bars` in
`ports/hollowknight/aspect.txt`.

On RK3326 handhelds (the R36S family, the BattleXP G350) the graphics driver made the game wait at
every frame until the GPU had finished drawing it. The port makes the game's graphics calls, and
shows each frame, from threads of its own, so the game goes on with the next frame: the same calls in
the same order, the same picture (`UA_PRESENT_THREAD` and `UA_GL_REC` in `port.env`). Greenpath on
the G350: 17.5 -> 30 - 33 fps. Nothing changes on the RG34XX-SP, which has no use for them.

**Updating:** install a newer release over the old one, as you installed the first: the game you
already have keeps running as it was set up, saves untouched. What a newer setup does (code patches,
smaller cinematics) reaches it when it is set up again: put your copy back in `ports/hollowknight/gamedata/`,
delete `.setup_done64` and launch. (A 32-bit install: above, "64-bit only".)

## The picture

On every handheld the port turns on these by itself (`ports/hollowknight/port.env`):

- no background blur: the far background is drawn sharp instead of blurred
- the game's world drawn smaller and scaled to the screen (a little softer): 540x360 (480x360 on 4:3
  screens, 480x480 on square ones); the HUD, the inventory, the map and the text at the screen's own size
- the game's own video options at their lowest: Shader Quality Low, Particle Effects Low, Dithering
  and Noise off, until you choose otherwise in its Options, Video
- Unity's graphics jobs (the same picture, less work for the game's main thread)
- the sound mixed at 24 kHz instead of 48 kHz (slightly duller highs, the same sounds)
- one Unity job thread instead of three (the same game; the handheld's cores go to the game itself)

Until 2026.11.12 the smaller world and the last three were only for handhelds with 1 GB of memory or
less. Bigger handhelds, many with the same four small cores, drew at the screen's own size without
them (and on RK3326-type graphics drivers without the port's present thread, which needs the smaller
size), and testers saw them run slower than 1 GB handhelds. Every handheld now gets what the port is
tested with.

The setup also converts the textures at 0.375 of their size, the text and the light around the Knight at
full size: Hallownest's art,
made for 1080p screens, still has about a texel for each pixel of the game's 540x360 picture. It packs
them in larger compressed blocks (ASTC 6x6 instead of 4x4: less than half the memory, a little less
detail; City of Tears 623 -> 588 MB on an RG34XX-SP with Knulli, the same frame rate; testers found
8x8 visibly blocky). The light around the Knight is a small soft picture (128x121) drawn many times its
size: smaller and in 6x6 blocks its edge showed the blocks, so from 2026.11.19 it keeps its size (4x4, 15 KB). On handhelds with 1 GB of memory or less it keeps at most 16 MB of a scene's
sounds decoded in memory (36 MB on bigger handhelds, a little less work for their CPU); the longer
ones are decoded as they play. Handhelds with dArkOS keep EmulationStation in
memory while the game runs (up to about 126 MB), and with no swap the game ran a 1 GB handheld out of
memory in City of Tears before this. Measured on an RG34XX-SP with muOS in City of Tears: the game
663 -> 597 MB, the same frame rate, the same picture side by side. A game set up by an earlier release
keeps its textures and sounds as they were (the setup no longer has your copy's originals): to get
these, install the release over your ports folder again, put your copy in `ports/hollowknight/gamedata/` again and delete `ports/hollowknight/.setup_done64`;
the next launch sets the game up again and your saves stay. Building the port yourself,
`[convert.textures] scale = 1.0` and `block = [4, 4]` in `port.toml` keep the textures full size.

And it makes the cinematics smaller: 960x540 instead of 1920x1080, which looks the same on these
screens and plays at the videos' own 30 pictures a second (at full size a handheld's small cores
cannot decode them in time and they played in slow motion; until 2026.11.12 only on 1 GB handhelds). Not where the handheld's video
engine decodes them through the port's libpmhwdec (Allwinner handhelds with Knulli or muOS, such as
the RG34XX-SP, and RK3326 handhelds with dArkOS, such as the G350): there they stay at full size and
the setup is about ten minutes shorter. On dArkOS the launcher opens the video decoder to the game
(its two device files, which are root-only there) while the game runs, and puts them back as they
were when it ends. A game set up by an earlier
release gets this once, on its next launch after the update (a few minutes; PortMaster's patcher
shows it). Set `[convert.video] mode = "off"` in `port.toml` to keep them as they are.

The game play does not change. Measured in King's Pass on the RG34XX-SP while walking, attacking
and jumping: about 48 fps with the previous options (the blur at the game's Low, 48 kHz), 54 - 56
with these, and about six times fewer slow frames (over 25 ms).

The port is tested with all of these on, and the setup offers no other picture. Each one costs
frame rate when it is off; to turn one off anyway, add its line at the top of `port.env`:

```bash
export ASMPATCH_HK_BLUR=full   # the game's four-pass background blur
export UA_RENDER_SIZE=1280x768 UA_RENDER_PIXELS=   # draw at a size of your choice (the screen's shape is kept)
export UA_RENDER_SIZE= UA_RENDER_PIXELS=   # draw at the screen's own size
export UA_AUDIO_RATE=          # mix the sound at 48 kHz
```

**Text size.** Hollow Knight lays its words out for a 1920x1080 screen, so on a 720x480 handheld the item,
charm and journal descriptions come out about 13 pixels a line and the dialogue 17: hard to read on a 3.5"
screen, harder on a 2.8" one. The port lets the game's body text (descriptions, dialogue, the journal, the
map's labels, prompts; not titles, counters or the menus) grow to about the size the game draws it on a
1024-wide screen: 1.42x at 720x480, 1.6x at 640x480, 1.2x at 854x480, nothing from 1024x576 up
(asmpatch's `hk-text`, `ASMPATCH_HK_TEXT=auto` in `port.env`). Each text grows only as far as it still
fits its own box, as the game laid it out, and stays above the inventory's frame, the charms' Equip prompt
and the journal's divider: nothing runs out of its place, a conversation keeps the game's pages, nothing
gets smaller than the game's size. A text outside the inventory and the dialogue (the start screen's notice,
the prompts over the world) also stays inside the screen's sides on a 4:3 screen. On an RG34XX-SP a conversation runs at 59.6 fps, as without. A number
caps the growth there, an empty value keeps the game's size:

```bash
export ASMPATCH_HK_TEXT=1.25   # at most 1.25x
export ASMPATCH_HK_TEXT=       # the game's text size
```

A game set up by an earlier release gets the patch when it is set up again.

**Memory.** Hollow Knight keeps the text of all its languages loaded, whatever language you play in: the
Chinese, Japanese, Korean and Russian font pictures (uncompressed) and the Chinese font files, about 90 MB,
and loads them again with every room. The setup leaves them out of the rooms' load lists, and the port gives
back what the game loaded at its start (Unity loads one again whenever it is shown): in City of Tears on an
RG34XX-SP the game holds about 110 MB less (593 -> 480 MB) and the handheld kept 421 MB free instead of 308; on a
BattleXP G350 (dArkOS) 617 -> 492 MB and 353 MB free instead of 231.
The picture is the same in every language. A game saved in Chinese, Japanese, Korean or Russian (or with no
language chosen yet) keeps all of it loaded: Unity did not always load a font picture again for text already
on screen (the start screen's notice showed white blocks in Korean). After switching to one of those languages
in the game's options, start the game again. A game set up by an earlier release keeps the old way until it is set
up again (the launcher reads `convert=lazy` in `.setup_done64`).

Each room you visit also stays in memory: Hollow Knight gives back what earlier rooms loaded only after a
death (or a dream gate, a boss sequence) or once Unity's own memory passes 2.1 - 2.5 GB, which a 1 GB
handheld never reaches. Exploring without dying ran the memory down: 46 rooms of King's Pass, Dirtmouth,
the Crossroads and Greenpath took the game from 531 to 630 MB on an RG34XX-SP and its free memory down by
122 MB. Now a room change while the handheld has less than 150 MB free gives them back (asmpatch's
`hk-unload`, `ASMPATCH_HK_UNLOAD=150` in `port.env`; `export ASMPATCH_HK_UNLOAD=` at the top turns it
off). On the same 46 rooms it did so at 5 of 54 room changes, each of those loads 0.4 - 1 s longer (one
3.9 s, in Greenpath), and the handheld kept 143 - 155 MB free instead of falling to 93; the same frame
rate, the same game. With more than 150 MB free nothing changes. A game set up by an earlier release gets
the patch when it is set up again.

One more reduction is there to try and is not on by itself, because it takes scenery away: with
this line at the top of `port.env` the far background (what the game shows blurred: far walls,
waterfalls, far vines) is not drawn at all and the fog stands before black. The game play is the
same; a slow handheld has fewer things to draw in big rooms (Greenpath: 53 -> 56 fps on an
RG34XX-SP, 33 -> 35 on a G350).

```bash
export ASMPATCH_HK_BLUR=off,hide   # the far background not drawn
```

## Controls

The buttons work **by position**, as in the game on every controller: the **bottom face button
jumps and confirms** in menus. The game's button prompts show the letters printed on Anbernic,
Miyoo, Powkiddy, TrimUI and R36S-type handhelds (the Nintendo layout: **B** at the bottom, **A** on
the right), with the game's own Switch button pictures. Below, each button is named by that letter
and its position.

| Button | In the game | In menus |
|---|---|---|
| D-pad | move; with up or down, the nail and spells go that way | move the selection |
| **B** (bottom) | jump | confirm |
| **Y** (left) | attack with the nail | |
| **A** (right) | focus (hold) and cast spells | back |
| **X** (top) | Dream Nail | |
| **R2** | dash | |
| **L2** | Crystal Dash | |
| **L1** | quick map | |
| **R1** | quick cast | |
| **Select** | inventory | |
| **Start** | pause | |
| **Select + Start** | quit the game (PortMaster's exit hotkey) | |

These are Hollow Knight's own default controls; the game's **Options, Controller** changes them.

Handheld printed like an Xbox pad (A at the bottom)? The setup asks which letters your buttons have
(from 2026.11.09.4); to change it later, put `xbox` or `nintendo` in `ports/hollowknight/buttons.txt`:
with `xbox` the prompts show the game's Xbox buttons. The buttons themselves never move.

**muOS** has two button layouts of its own, and the port follows the one you use, as muOS's other
ports do. With **Modern** the table above applies. With **Retro**, muOS's default, the buttons go by
their letters, as in muOS's menus: **A** (right) jumps and confirms, **B** (bottom) focuses and goes
back, **X** (top) attacks, **Y** (left) is the Dream Nail. The prompts show the printed letters with
both.

Test releases up to 2026.11.08.2 named the pad as a Switch Pro Controller, and the game took its
buttons by their letters (the right button jumped and confirmed). From 2026.11.08.3 they work as
above.

## Reporting problems

Use the
[issue forms](https://github.com/wild1walker/portmaster-hollowknight/issues/new/choose): they ask
for the details that help.

Please don't attach game files, and don't ask for them. Logs from the port are fine.

## For developers

The port is made with [portmaster-unity](https://github.com/wild1walker/portmaster-unity):
`port/hollowknight/port.toml` holds its settings, and everything else in `port/hollowknight/` was
first generated from it by `pmunity port new`. The launcher (`Hollow Knight.sh`) and `setup/patchscript`
are kept by hand since; regenerate into a scratch folder and copy only `port.env`,
`setup/convert.json` and `port.build.json` back:

```bash
cd portmaster-unity/convert
python -m pmunity port new hollowknight --data <the GOG game folder> --out <this repo>/port/hollowknight
```

`port/hollowknight/package.sh` builds the release zip (set `PMUNITY` to a portmaster-unity
checkout with its runtime built). Hollow Knight is also a test case for those tools: what it needs
gets fixed there, so other Unity ports benefit too.

## Licence and credits

The code in this repository is under the [MIT licence](LICENSE).

Hollow Knight is made by Team Cherry; this project is not made or endorsed by them. Unity is a
trademark of Unity Technologies; this project is not affiliated with Unity.
