# EFB frontend

This React app runs inside the X-Plane avionics browser supplied by the EFB plugin.

## Commands

Run these from this directory:

- `pnpm run dev` starts the Vite development server for browser-only UI work.
- `pnpm run build` creates the self-contained production page in `dist/`.
- `pnpm run deploy` runs the full build and deploy flow. See [`../README.md`](../README.md).
- `pnpm run lint` runs oxlint.

The production frontend is bundled as one HTML page because X-Plane's avionics browser loads it from the plugin's `resources/www/` folder.

## X-Plane bridge

The C++ plugin registers `xplane.getDataref`, `xplane.setDataref`, and `xplane.efbDebug` browser functions. [`src/dataref.ts`](src/dataref.ts) wraps the dataref calls and provides `DatarefPoller`, which pages can use to subscribe to values. The plugin resolves dataref handles through XPLM and services browser requests on the simulator side.

## Layout

- `src/App.tsx`: application shell, navigation, and error boundary.
- `src/pages/`: EFB screens.
- `src/dataref.ts`: browser-to-plugin data access helpers.
- `public/`: static files copied into the production frontend.
- `vite.config.ts`: React and single-file production bundling.
