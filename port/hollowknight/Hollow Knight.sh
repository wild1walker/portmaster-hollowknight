#!/bin/bash

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

GAMEDIR="/$directory/ports/hollowknight"
cd $GAMEDIR
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1

# 64-bit only: Unity's arm64 player with the game's code on Unity's Mono; the build is in arm64/ (.setup_done64)
echo "$CFW_NAME, $DEVICE_NAME, ${DISPLAY_WIDTH}x${DISPLAY_HEIGHT}, $(uname -m)"
if [ "$(uname -m)" != aarch64 ]; then
  pm_show_error "Hollow Knight needs a 64-bit ARM (aarch64) system (this one: $(uname -m))." --title "64-bit system needed"
  pm_finish
  exit 1
fi
READY=.setup_done64; GAME="$GAMEDIR/arm64"
rm -rf ua_host64 pmhwdec64 hollowknight.ini   # an earlier release's files this one has under other names, or not at all

# Rockchip vendor kernels keep the video decoder root-only: open to the video group while the game runs
nodes=()
for n in /dev/vpu_service /dev/hevc_service; do
  [ -e "$n" ] && ! { [ -r "$n" ] && [ -w "$n" ]; } || continue
  o=$(stat -c '%u:%g:%a' "$n") && $ESUDO chgrp video "$n" && $ESUDO chmod 660 "$n" && nodes+=("$n:$o")
done
trap 'for e in "${nodes[@]}"; do o=${e#*:}; $ESUDO chown "${o%:*}" "${e%%:*}"; $ESUDO chmod "${o##*:}" "${e%%:*}"; done; pm_message_end' EXIT

# An earlier release's 32-bit build (.setup_done), which this release cannot run: its game files (about 1.9 GB) go when
# the 64-bit setup has the game's files to start from, so the setup has their room; its saves (data/) stay
old32() {
  rm -rf HollowKnight.apk main.1.com.pmunity.hollowknight.obb lib assets Game_Data android_package.json plugins.map goggame-*.info
  echo "the 32-bit build's game files removed (its saves stay in data/)"
}
# First launch: the setup builds the game from the player's copy in gamedata/ (PortMaster's patcher)
if [ ! -f "$READY" ]; then
  [ -f .setup_done ] && [ -f HollowKnight.apk ] && [ -n "$(ls -A gamedata 2>/dev/null | grep -vx -e PUT_GAME_FILES_HERE.txt -e .setup64)" ] && old32
  if [ -f setup/patchscript ]; then
    export GAMEDIR DEVICE_ARCH controlfolder
    export PATCHER_FILE="$GAMEDIR/setup/patchscript" PATCHER_GAME="Hollow Knight" PATCHER_TIME="one to three hours, once"
    export PATCHER_QUESTIONS="$GAMEDIR/setup/questions.lua"
    chmod +x "$PATCHER_FILE"
    source "$controlfolder/utils/patcher.txt"
    cd "$GAMEDIR"
  fi
  if [ ! -f "$READY" ]; then
    if [ ! -f setup/patchscript ]; then
      pm_show_error "Hollow Knight's setup files are missing. Install the port again from PortMaster, put GOG's Linux installer, or the game folder from GOG or Steam, in ports/hollowknight/gamedata and launch again." --title "Setup needed"
    elif [ -f .setup_done ] && [ ! -f gamedata/.setup64/.data ]; then   # an earlier release's 32-bit build, and the setup found no game
      pm_show_error "This release of Hollow Knight is 64-bit only, and the game on this card was set up for the 32-bit build. Put GOG's Linux installer, or the game folder from GOG or Steam, in ports/hollowknight/gamedata again and launch again: the setup runs once more (one to three hours). Your saves are kept (log: ports/hollowknight/patchlog.txt)." --title "Setup needed again"
    else
      pm_show_error "Hollow Knight is not set up yet. Put GOG's Linux installer, or the game folder from GOG or Steam, in ports/hollowknight/gamedata and launch again. A setup that stopped continues from there (log: ports/hollowknight/patchlog.txt)." --title "Setup needed"
    fi
    pm_finish
    exit 1
  fi
fi
rm -rf gamedata/.setup gamedata/.setup64   # a finished setup's work folders
# an earlier release's 32-bit build: its saves (data/) go to the 64-bit build once, where it has none yet
if [ -d data ] && [ ! -d arm64/data ]; then
  mkdir -p arm64/data
  for d in files shared_prefs external; do
    [ -d "data/$d" ] && cp -a "data/$d" arm64/data/ && echo "the 32-bit build's saves: data/$d copied to arm64/data/"
  done
fi
[ -f .setup_done ] && [ -d arm64/data ] && old32 && rm -f .setup_done   # (if the setup did not: no game files were in gamedata/)

export SDL_GAMECONTROLLERCONFIG="${SDL_GAMECONTROLLERCONFIG:-$sdl_controllerconfig}"
export UA_FPS=10   # a frame-rate line every 10 s in log.txt
# the setup's answers (aspect.txt: fill or bars; buttons.txt: nintendo or xbox prompts)
case "$(cat aspect.txt 2>/dev/null)" in fill) export ASMPATCH_HK_ASPECT=fill ;; bars) export ASMPATCH_HK_ASPECT= ;; esac
case "$(cat buttons.txt 2>/dev/null)" in nintendo) export UA_PAD_LETTERS=nintendo ;; xbox) export UA_PAD_LETTERS=xbox ;; esac
# muOS's Retro layout (its default) sends the buttons by their printed letters: the game's own letters match them
[ "$CFW_NAME" = muOS ] && case "$(readlink "$SDL_GAMECONTROLLERCONFIG_FILE" 2>/dev/null)" in *retro.txt) export UA_PAD_LETTERS=xbox ;; esac
# settings that need a code patch or step of the setup stay off without it (the setup lists them in $READY)
grep -qs hk-render-size "$READY" || export UA_RENDER_SIZE_VAR=
grep -qs "convert=lazy" "$READY" || export UA_UNLOAD_ASSETS=
# port.env gives the other languages' fonts back after the start, unless the game uses them (or has no language yet)
case "$(awk -F'\t' '$1 == "s" && $2 == "M2H_lastLanguage" { print $3 }' \
         "$GAME/data/shared_prefs/com.pmunity.hollowknight.v2.playerprefs.prefs" 2>/dev/null | tail -n 1)" in
  ""|JA|KO|ZH|ZH_TW|RU) export UA_UNLOAD_ASSETS= ;;
esac
[ -f port.env ] && source port.env
[ -f answers.env ] && source answers.env
# no analog sticks (device_info.txt): the d-pad is the pad's only stick
if [ "${ANALOG_STICKS:-2}" = 0 ]; then
  case "${UA_DPAD_STICK:-}" in auto|auto,both) export UA_DPAD_STICK=${UA_DPAD_STICK/auto/1} ;; esac
fi
chmod +x ua_host pmhwdec/pmhwdec-cedard 2>/dev/null

$GPTOKEYB2 ua_host &   # exit hotkey only: the game reads the pad itself
pm_platform_helper "$GAMEDIR/ua_host"

./ua_host "$GAME"

pm_finish
