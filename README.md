# Nightly MiSTer cores

Get the nightly test builds of MiSTer cores together with your normal updates.

Nightly builds are for testing and can have faults. Back up your SD card first. Only report a bug in a nightly build if the core's author knows you are using one.

## Nightly cores

1. Download [`downloader_unstable_nightlies_folder.ini`](https://raw.githubusercontent.com/misteraddons/mister_unstable_updater_scripts/main/downloader_unstable_nightlies_folder.ini) (right-click, save).
2. Copy it to the top folder of the MiSTer SD card, next to `downloader.ini`.
3. Run Update All or the Downloader as usual.

You find the cores in the `_Unstable` folder of the MiSTer menu. Your normal cores stay as they are. To stop, delete the `.ini` file and the `_Unstable` folder.

## Nightly MiSTer program

This is the program that runs the menu and loads the cores.

1. Copy [`nightly_main.sh`](Scripts/nightly_main.sh) to the `Scripts` folder on the SD card.
2. Run it from the Scripts menu and choose the nightly or the stable version. The MiSTer then restarts.

Run it again to go back to the stable version. A new stable release also replaces the nightly at your next normal update.

If the MiSTer doesn't start afterwards, put the SD card in a computer. Delete `MiSTer` and rename `.MiSTer.old` to `MiSTer`.

## If you have the older scripts

`update_unstable.sh` with `update_unstable.ini` still works, but the small `.ini` file above replaces both. `nightly_main.sh` replaces `update_unstable_main.sh`.

## Thanks

To theypsilon for the database of nightly cores, and to VampierMSX for the first version of the program script.
