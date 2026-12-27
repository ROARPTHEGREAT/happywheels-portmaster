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

source "$controlfolder/control.txt"
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

# Case-safe GAMEDIR detection for StockOS MOD (TF1/TF2 Roms/PORTS) and standard PortMaster CFWs
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -d "$SCRIPT_DIR/happywheels" ]; then
  GAMEDIR="$SCRIPT_DIR/happywheels"
elif [ -d "/$directory/PORTS/happywheels" ]; then
  GAMEDIR="/$directory/PORTS/happywheels"
else
  GAMEDIR="/$directory/ports/happywheels"
fi

SAVEDIR="$GAMEDIR/savedata"
CONFDIR="$SAVEDIR/config"
LOCALDIR="$SAVEDIR/local"
BINARY="OpenWheels"

cd "$GAMEDIR" || exit 1
> "$GAMEDIR/log.txt" && exec > >(tee "$GAMEDIR/log.txt") 2>&1

echo "=== Happy Wheels (OpenWheels) PortMaster Launcher ==="
echo "CFW_NAME=$CFW_NAME DEVICE_NAME=$DEVICE_NAME DEVICE_ARCH=$DEVICE_ARCH"
echo "DISPLAY=${DISPLAY_WIDTH}x${DISPLAY_HEIGHT} GAMEDIR=$GAMEDIR"

$ESUDO mkdir -p "$CONFDIR" "$LOCALDIR"
$ESUDO chmod +x "$GAMEDIR/$BINARY" "$GAMEDIR/box64/box64" 2>/dev/null || true

# Mount Westonpack runtime (weston_pkg_0.2.squashfs)
weston_dir="/tmp/weston"
weston_runtime="weston_pkg_0.2"
weston_file="$controlfolder/libs/${weston_runtime}.squashfs"
if [ ! -f "$weston_file" ] && [ -f "$controlfolder/libs/${weston_runtime}.aarch64.squashfs" ]; then
  weston_file="$controlfolder/libs/${weston_runtime}.aarch64.squashfs"
fi

if [ ! -f "$weston_file" ]; then
  if [ ! -f "$controlfolder/harbourmaster" ]; then
    pm_message "This port requires weston_pkg_0.2.squashfs from PortMaster. Please update PortMaster or place weston_pkg_0.2.squashfs in PortMaster/libs/."
    sleep 5
    exit 1
  fi
  $ESUDO "$controlfolder/harbourmaster" --quiet --no-check runtime_check "${weston_runtime}.squashfs"
fi

if [ ! -f "$weston_file" ]; then
  pm_message "Missing runtime: weston_pkg_0.2.squashfs. Connect to Wi-Fi and install it in PortMaster -> Options -> Runtime Manager."
  sleep 5
  exit 1
fi

$ESUDO mkdir -p "$weston_dir"
if [[ "$PM_CAN_MOUNT" != "N" ]]; then
  $ESUDO umount "$weston_dir" 2>/dev/null || true
fi
$ESUDO mount "$weston_file" "$weston_dir"

# Expose libOpenGL.so.0 -> gl4es_glxpass/libGL.so.1 in tmpfs (FAT32/exFAT-safe)
OW_GL_DIR="/tmp/ow_gl"
$ESUDO rm -rf "$OW_GL_DIR"
$ESUDO mkdir -p "$OW_GL_DIR"
if [ -f "$weston_dir/lib_aarch64/graphics/gl4es_glxpass/libGL.so.1" ]; then
  $ESUDO ln -sf "$weston_dir/lib_aarch64/graphics/gl4es_glxpass/libGL.so.1" "$OW_GL_DIR/libOpenGL.so.0"
fi

# ROCKNIX Panfrost/Freedreno compatibility
if [[ "$CFW_NAME" = "ROCKNIX" ]]; then
  export rocknix_mode=1
fi

# Launch gptokeyb in xbox360 mode so OpenWheels recognizes "Microsoft X-Box 360 pad" (Layout::Xpad)
# Gives full native menu highlight navigation + driving controls + Select+Start exit hotkey
$GPTOKEYB "$BINARY" xbox360 &
sleep 0.5

WIN_W="${DISPLAY_WIDTH:-720}"
WIN_H="${DISPLAY_HEIGHT:-480}"

echo "Launching OpenWheels (${WIN_W}x${WIN_H}) under Westonpack crusty_glx_gl4es + Box64..."

$ESUDO env \
  WRAPPED_LIBRARY_PATH="$OW_GL_DIR:$GAMEDIR/libs.aarch64" \
  BOX64_LD_LIBRARY_PATH="$GAMEDIR/box64/box64-x86_64-linux-gnu" \
  BOX64_EMULATED_LIBS="libpng16.so.16" \
  BOX64_DYNAREC=1 \
  BOX64_LOG=1 \
  ALSOFT_DRIVERS="alsa" \
  ALSOFT_CONF="$GAMEDIR/alsoft.conf" \
  "$weston_dir/westonwrap.sh" headless noop kiosk crusty_glx_gl4es \
  HOME="$SAVEDIR" \
  XDG_CONFIG_HOME="$CONFDIR" \
  XDG_DATA_HOME="$LOCALDIR" \
  "$GAMEDIR/box64/box64" "$GAMEDIR/$BINARY" --width "$WIN_W" --height "$WIN_H" --console

# Clean up Westonpack & mounts
$ESUDO "$weston_dir/westonwrap.sh" cleanup
$ESUDO rm -rf "$OW_GL_DIR"
if [[ "$PM_CAN_MOUNT" != "N" ]]; then
  $ESUDO umount "$weston_dir" 2>/dev/null || true
fi

pm_finish
