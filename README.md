# DockZero

A lightweight rootless iOS tweak designed to clean up the UI when using modern gesture tweaks (such as **GesturesXV**) on devices with a physical Home button.

## Features

* **Removes Keyboard Dock:** Hides the bottom empty space below the keyboard and moves the globe and dictation keys back into the main keyboard layout.
* **Hides Home Bar:** Completely removes the bottom Home Indicator pill (`MTLumaDodgePillView` & `MTStaticColorPillView`).
* **Trims Bottom Safe Area:** Resets bottom `safeAreaInsets` to `0.0` so apps and UI elements extend all the way to the bottom edge of the screen.
* **Fixes Control Center Status Bar Overlap:** Hides the redundant status bar header inside Control Center (`CCUIHeaderPocketView`) to prevent status bar duplication upon closing.

## Compatibility

* **iOS Version:** iOS 15.0 – 16.x+
* **Jailbreak Type:** Rootless (Dopamine, palera1n, etc.)
* **Architecture:** `iphoneos-arm64`

## Installation

1. Go to the [Releases](../../releases) page of this repository.
2. Download the latest `.deb` package (`eu.tomurisk.dockzero_x.x.x_iphoneos-arm64.deb`).
3. Open the downloaded file in **Sileo** or **Zebra** and tap **Install**.
4. Respring your device.

## Building from Source

This repository uses **GitHub Actions** to automatically compile the rootless `.deb` package and publish a new release on every push.

To build manually using [Theos](https://theos.dev):
```bash
make clean package FINALPACKAGE=1 THEOS_PACKAGE_SCHEME=rootless
```
