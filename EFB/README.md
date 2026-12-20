# X-Plane EFB starter

This folder contains a small, reusable X-Plane cockpit EFB integration: a React frontend, a C++ XPLM plugin, and the X-Plane SDK headers/libraries used to build the plugin. The integration currently targets macOS and the XPLM 4.4 API.

## One-command build and deploy

Requirements: macOS, CMake, Xcode Command Line Tools, Python 3, `rsync`, and `pnpm`. The included X-Plane SDK is used by default. From `frontend/`, run:

```sh
pnpm run deploy
```

The command installs the locked frontend dependencies, builds the single-page React app, builds the universal macOS plugin, and updates the EFB plugin in the project aircraft folder at `../A320-251N/plugins/EFB/`. It only replaces `mac_x64/EFB.xpl` and `resources/www/` there. It does not write to an X-Plane installation.

For a different aircraft folder in the project root, set `AIRCRAFT_NAME`:

```sh
AIRCRAFT_NAME=MyAircraft pnpm run deploy
```

To use a separately installed SDK, set `XPLANE_SDK_DIR` to the SDK root containing `CHeaders/` and `Libraries/Mac/`.

## How it fits together

- `frontend/` is the React app. Vite inlines its production assets into one HTML page for the avionics browser.
- `src/` is the XPLM plugin. It creates the avionics device, loads `resources/www/index.html`, forwards touch/scroll input, and exposes the dataref/debug browser functions.
- `SDK/` contains the X-Plane SDK used to compile the plugin. Its license and version notes are in `SDK/README.txt` and `SDK/license.txt`.
- The aircraft cockpit object defines the EFB screen surface and binds it to the plugin's avionics device; the aircraft integration lives in the aircraft folder outside this starter's source tree.

## Adapting the starter

1. Update `AIRCRAFT_NAME`/the aircraft folder and cockpit object binding for the target aircraft.
2. Build screens under `frontend/src/pages/`; use `src/dataref.ts` for dataref access and subscriptions.
3. Add or change XPLM behavior in `src/plugin.cpp` and `src/plugin.hpp`.
4. Run `pnpm run deploy` from `frontend/` to build and update that project's aircraft folder. Copy the EFB plugin folder to an X-Plane installation separately when you want to test it in the simulator.

The deployment script is intentionally macOS-specific because it builds a universal `.xpl` using the macOS XPLM framework. A Windows or Linux port needs platform-specific linking and plugin output paths.
