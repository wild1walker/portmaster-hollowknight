# Hollow Knight on PortMaster

## Notes

Thanks to Team Cherry for creating Hollow Knight!

Hollow Knight runs on Unity's own Android player, run natively on the handheld's Linux by
[portmaster-unity](https://github.com/wild1walker/portmaster-unity)'s `ua_host` (Unity's 64-bit player: the
port is 64-bit only). No game files come
with this port: you provide your own copy, and the first launch builds the game from it on the
handheld.

## What you need

- **Hollow Knight for Linux (Unity 6000.0.61f1): GOG's installer as downloaded (hollow_knight_*.sh, no renaming), or the game folder from GOG or Steam.** The setup checks the Unity version it was built with (this port is made
  for 6000.0.61f1).
- Unity's Android player comes with the port (`donor/`: small games built with Unity for it, whose APKs carry the player; they stay on the card for a later setup); nothing is downloaded, no Wi-Fi.
- About 15.5 GB free on the card during the setup when you start from GOG's installer (the setup
  checks it before unpacking), about 8 GB from the installed game folder, about 4 GB once it is done.
- A handheld with a 64-bit (aarch64) system and GLES 3. The port is 64-bit only (no 32-bit libraries
  needed): Unity's 64-bit player with the game's code on Unity's Mono, in arm64/, nothing compiled, nothing
  downloaded. Tested on an Anbernic RG34XX-SP (Knulli, muOS) and a BattleXP G350 (dArkOS).

## Setting it up

1. Copy the game (its Linux folder from GOG or Steam, the archive it came in, or GOG's Linux installer
   `.sh` as downloaded, without renaming it) into `ports/hollowknight/gamedata/`. Steam's Linux files from
   any PC with Steam: in Steam's console (`steam://open/console`), `download_depot 367520 367523`, then
   copy the folder Steam names when it is done.
2. Launch Hollow Knight from the Ports menu. PortMaster's patcher shows the setup's progress: it finds
   (or unpacks) the game, unpacks Unity's player, converts the game for the handheld's GPU and
   packs it for the player (about 45 minutes on an RG34XX-SP with Knulli; about ten more for the
   cinematics on handhelds whose video engine the port cannot use). If it is interrupted, launch
   again: it continues where it stopped.
   The log is `ports/hollowknight/patchlog.txt`.
3. When it is done the game starts. The setup uses up the game's folder in `gamedata/` (its files
   are moved into the converted game), and deletes the archives or installers you put there once
   the game is built (`keep_installers=1` in `ports/hollowknight/setup.txt` keeps them).

Saves and settings: `ports/hollowknight/arm64/data/`. PortMaster's exit hotkey quits. The game's options
(the button letters, the picture, ...) are in `ports/hollowknight/port.env`; `log.txt` is the last
run's log.

**Updating:** install a newer release over this one, as you installed it: the game you
already have keeps running as it was set up, saves untouched. What a newer setup does (code patches,
smaller cinematics) reaches it when it is set up again: put your copy back in `ports/hollowknight/gamedata/`,
delete `.setup_done64` and launch.

**Coming from a 32-bit install** (a game that a release up to 2026.11.19 set up on a handheld with 32-bit
libraries: `.setup_done` is there, `.setup_done64` is not): install the new release over
it, put your copy of the game in `ports/hollowknight/gamedata/` again (the first setup used it up) and launch.
The 64-bit setup runs once, as on a first launch (the same questions, the same time); without the game's
files the launcher says that it needs them. With them there, the launcher first removes the 32-bit build's
game files, which this release cannot run (about 1.9 GB: `HollowKnight.apk`, `lib/`, `assets/`,
`Game_Data/`), so the card needs no more room than a first setup. Your saves are kept: `data/`, the 32-bit
build's saves, stays where it is, and when the 64-bit game first starts the launcher copies them once into
`arm64/data/`. Your own lines in `port.env` go with any new release (the zip brings its own). A 64-bit build
that an earlier release set up goes on as it is.

## The picture

The picture fills 4:3 (640x480) and 3:2 (720x480) screens: the game's own rule for 16:10 screens
(the width of 16:9, a little more above and below) carried down to them, instead of black bars. To
keep the bars, put `bars` in `aspect.txt` (the setup asks; `fill` fills the screen again).

A screen mounted sideways in the handheld (the RG28XX's) gets the picture turned onto it by the GPU,
the way PortMaster says the screen is turned. Should it come out upside down, add
`export UA_ROTATE=90` at the top of `port.env` (`UA_ROTATE=0` turns nothing).

On every handheld the port gives a little of the picture for speed, the game play never: no
background blur, the game's world drawn smaller and scaled up (540x360, 480x360 on 4:3 screens,
480x480 on square ones; the HUD, inventory, map and text at the screen's own size), the game's own
video options at their lowest (until you change them in its Options, Video), the sound mixed at
24 kHz, the textures smaller and more compressed (0.375 of their size, ASTC 6x6; the text and the light
around the Knight at full size), and the cinematics too where the handheld's video engine cannot play them (it does on
Allwinner handhelds with Knulli or muOS and RK3326 ones with dArkOS, through the port's libpmhwdec; on
dArkOS the launcher opens the decoder's two device files to the game while it runs and puts them back
as they were when it ends). Until 2026.11.12 most of these were only for handhelds with 1 GB of
memory or less, and bigger handhelds could run slower than 1 GB ones. The port is tested with all of
these on; each costs frame rate when it is off. To turn one off anyway, add its line at the top of
`port.env`:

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

The buttons work by position, as in the game on every controller: the bottom face button jumps and
confirms. The prompts show the letters printed on Anbernic, Miyoo, Powkiddy, TrimUI and R36S-type
handhelds (B at the bottom, A on the right), with the game's own Switch button pictures.

| Button | Action |
|--|--|
| D-pad | Move; with up or down, the nail and spells go that way |
| B (bottom) | Jump; confirm in menus |
| Y (left) | Attack with the nail |
| A (right) | Focus (hold) and cast spells; back in menus |
| X (top) | Dream Nail |
| R2 | Dash |
| L2 | Crystal Dash |
| L1 | Quick map |
| R1 | Quick cast |
| Select | Inventory |
| Start | Pause |
| Select + Start | Quit |

These are Hollow Knight's own default controls; its Options, Controller changes them. A handheld
printed like an Xbox pad (A at the bottom): the setup asks which letters your buttons have; to change
it later, put `xbox` (or `nintendo`) in `buttons.txt`, and the prompts show the game's Xbox buttons.
The buttons never move. On muOS its button layout decides: with Retro, its default, the buttons go by
their letters (A, on the right, jumps and confirms), with Modern by position; the prompts show the
printed letters with both.

## Compile

Nothing is compiled on the handheld: the setup builds the game from your copy with the tools in
`setup/`. The port itself (`ua_host`, the setup's `pmu` and `asmpatch`) is built from
[portmaster-unity](https://github.com/wild1walker/portmaster-unity), and the release zip by
`port/hollowknight/package.sh` in [portmaster-hollowknight](https://github.com/wild1walker/portmaster-hollowknight)
(its README, "For developers").

## Licences

The port's code is MIT (`licenses/`). The setup tools stay in `setup/` after the setup (setting the
game up again uses them); their licences are in `licenses/` too. Unity is a trademark of Unity Technologies; this port is not
affiliated with Unity Technologies or the game's makers.
