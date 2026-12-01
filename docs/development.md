# Development and packaging

Use Node 22.13 or later. Install dependencies with `npm ci`; use `npm run dev` for a browser preview and open the URL printed by Vite. `npm test` runs unit tests and `npm run build` checks types and builds the frontend.

## Browser checks

```sh
npx playwright install chromium
npm run test:e2e
npm run screenshots
```

See [verification](testing.md) for coverage, manual checks and screenshot provenance.

## Linux (Fedora, Debian/Ubuntu, AppImage)

Install Rust and the Linux build dependencies described by [Tauri](https://v2.tauri.app/start/prerequisites/):

```sh
# Fedora
sudo dnf install rust cargo webkit2gtk4.1-devel openssl-devel curl wget file \
  libappindicator-gtk3-devel librsvg2-dev libxdo-devel gcc gcc-c++ make patchelf

# Ubuntu / Debian
sudo apt-get install -y libwebkit2gtk-4.1-dev build-essential curl wget file \
  libxdo-dev libssl-dev libayatana-appindicator3-dev librsvg2-dev patchelf libfuse2t64
```

Run `npm run tauri -- dev` for development, or build Linux packages (`.rpm`, `.deb`, and `.AppImage` configured in `src-tauri/tauri.linux.conf.json`) using the retained Rust lockfile:

```sh
APPIMAGE_EXTRACT_AND_RUN=1 npm run tauri -- build -- --locked
```

Generated bundles appear under `src-tauri/target/release/bundle/{rpm,deb,appimage}/`. Linux uses a taskbar-visible window; desktop blur is available only on Windows.

## KDE Plasma 6 widget

The native QML/JavaScript Plasma 6 widget lives in `plasma-widget/`. See [`plasma-widget/README.md`](../plasma-widget/README.md) for installation via `kpackagetool6`, testing via `plasmawindowed`, and `.plasmoid` packaging (`./plasma-widget/scripts/build-release.sh`).

## Windows

Install Rust, Microsoft C++ Build Tools with the Desktop development with C++ workload, and the WebView2 prerequisites described by [Tauri](https://v2.tauri.app/start/prerequisites/).

```sh
npm run tauri -- dev
npm run tauri -- build -- --locked
```

This produces both:
- `src-tauri/target/release/bundle/nsis/ORBIT_<version>_x64-setup.exe` (current-user NSIS installer)
- `src-tauri/target/release/orbit.exe` (standalone portable executable requiring no installation)

The tray menu provides **Show ORBIT** and **Quit ORBIT**; native desktop interaction and installation remain to be tested on Windows.

### Automated GitHub Releases

Pushing a version tag (`v*`, matching `package.json`, `src-tauri/Cargo.toml`, `src-tauri/tauri.conf.json`, and `plasma-widget/package/metadata.json`) triggers `.github/workflows/release.yml`, which builds and attaches Windows setup + portable `.exe`, Linux `.deb` + `.AppImage` + `.rpm`, the KDE Plasma 6 `.plasmoid`, and SHA-256 checksums directly to the GitHub Release page without committing build outputs to Git.

### Windows release verification checklist

1. Install the `*-setup.exe` package and also test running the standalone `*-portable.exe` binary on Windows, recording the Windows version, display scaling and ORBIT commit/version.
2. Check city and weather settings, clock details, edge/corner resizing, scrolling, lock and pin, and settings after a full quit/relaunch.
3. Verify Show ORBIT in the tray, focus-loss restoration, Win+D, Explorer restart, sleep/resume and monitor changes. Check install, upgrade and uninstall paths.
4. Record results in [verification](testing.md), capture native Windows screenshots and resolve failures. Choose the signing policy before distributing signed installers.

Autostart, single-instance handling and visible-screen recovery are tracked in the [roadmap](progress.md). CI build success alone is not a native interaction result.

## Data and offline behavior

The clock and bundled city search work offline. Weather is optional and cached in memory; a new offline launch has no saved forecast. If a refresh fails during a session, ORBIT labels the last successful forecast as saved and suppresses stale animated scenes. Local time follows the device timezone; Local weather requires an explicit location.

City lists migrate to version 3 with backups before replacement. Unknown future schemas are preserved. The recovery screen resets only ORBIT's storage keys. Custom images are resized locally and are not uploaded. See [architecture](architecture.md).

Weather and worldwide city search are provided by [Open-Meteo](https://open-meteo.com/). Data is attributed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/); review the provider's [terms](https://open-meteo.com/en/terms) for the intended distribution model.
