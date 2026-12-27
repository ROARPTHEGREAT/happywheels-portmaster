# Happy Wheels (OpenWheels) for PortMaster

A [PortMaster](https://portmaster.games) port for the **Anbernic RG34XXSP** and similar 64-bit handhelds, by
[ROARPTHEGREAT](https://github.com/ROARPTHEGREAT).

| | |
|---|---|
| Tested | Anbernic RG34XXSP |
| Expected to work, not confirmed | other Anbernic H700 models and other 64-bit PortMaster handhelds |
| You need | the game assets from the OpenWheels v0.5.8 Linux release |

**No game files are included.** Please buy the game and support its developers.

## Install

1. Download `happywheels.zip` from [Releases](../../releases/latest) and unzip it on your PC.
2. Add your files as the **[full guide](port/happywheels/happywheels.md)** describes.
3. Copy `Happy Wheels.sh` and the `happywheels` folder into your handheld's ports folder: `Roms/PORTS` on Anbernic Stock OS MOD,
   `roms/ports` on Knulli and ROCKNIX. On muOS the `.sh` goes into `ROMS/Ports` and the folder into `ports`.
4. Launch it from the Ports menu. **Select + Start** quits.

If it doesn't start, open an issue with your device, your firmware and `happywheels/log.txt`.

## Credits and licences

- [OpenWheels](https://github.com/officialmelon/OpenWheels) by officialmelon (MIT), [Box64](https://github.com/ptitSeb/box64)
- The [PortMaster](https://portmaster.games) team

The launcher and port files are MIT ([LICENSE](LICENSE)). Bundled tools keep their own licences, listed in the port
folder. The game and its trademarks belong to their owners, who are not affiliated with this project.
