# Happy Wheels (OpenWheels) — PortMaster

Powered by [OpenWheels](https://github.com/officialmelon/OpenWheels) v0.5.8 running via Box64 v0.4.5 + PortMaster Westonpack (`weston_pkg_0.2.squashfs`, `crusty_glx_gl4es`).

## Installing

**The Happy Wheels assets are not included.** The OpenWheels program here is a modified build of v0.5.8 for this port
(MIT), so keep it when you add the assets.

1. Download `OpenWheels-linux-x86_64.tar.gz` **v0.5.8** from the
   [OpenWheels releases](https://github.com/officialmelon/OpenWheels/releases/tag/v0.5.8) and unpack it on your PC.
2. From it, copy `assets`, `generated`, `ios`, `gametext.tsv` and `soundlist.tsv` into `happywheels/`.
   **Do not copy its `OpenWheels` file.**
3. Copy `Happy Wheels.sh` and the `happywheels` folder into your ports folder.
4. Be online for the first launch, so PortMaster can download `weston_pkg_0.2`.

Saves are in `happywheels/savedata/`, the last run's log is `happywheels/log.txt`.

## Controls (Anbernic RG34XXSP)

| Button | Driving | Menus |
|---|---|---|
| D-Pad Right / Left Stick Up / R2 | Accelerate (move forward) | Move highlight right / up |
| D-Pad Left / Left Stick Down / L2 | Brake / Reverse (move back) | Move highlight left / down |
| D-Pad Up / Left Stick Left | Lean Back (tilt up) | Move highlight up / left |
| D-Pad Down / Left Stick Right | Lean Forward (tilt down) | Move highlight down / right |
| A | Primary Action (Jump / Jet / Grab) | Select / Confirm |
| B | Extra Action 2 (Ctrl) | Back / Cancel / Close |
| X | Extra Action 1 (Shift) | |
| Y | Eject | |
| L1 / R1 | Extra Action 1 / 2 | Previous / Next Chapter |
| Start | Pause | Resume |
| Select | Quick Restart (after death) | |
| Right Stick | | Scroll lists |
| R3 (Right Stick Click) | | Toggle free pointer (editor/sliders) |
| Select + Start (or Menu + Start) | Exit game cleanly | Exit game cleanly |

All driving and menu buttons can also be remapped inside **Options -> Quality of Life -> Controller**.
