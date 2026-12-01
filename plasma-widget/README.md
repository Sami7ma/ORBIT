# ORBIT — KDE Plasma 6 World Clock Widget

ORBIT's native KDE Plasma 6 desktop widget (`com.samuelmifta.orbit`), inspired by [design/reference-widget.png](design/reference-widget.png): rounded charcoal glass, four circular day-progress rings, warm yellow accents, and optional Open-Meteo weather.

> **Standalone desktop app:** For Windows (`.exe` installer & portable), Debian/Ubuntu (`.deb`), universal Linux (`.AppImage`), and Fedora (`.rpm`), use the root desktop application in [`../src-tauri`](../src-tauri) and the [GitHub Releases](https://github.com/Sami7ma/ORBIT/releases) page.

## Install on Fedora KDE Plasma 6

1. Install the KDE Plasma SDK helper if missing:

   ```bash
   sudo dnf install plasma-sdk
   ```

2. From `plasma-widget/`, run:

   ```bash
   ./scripts/install.sh
   ```

3. Right-click the desktop, choose **Add Widgets**, search for **ORBIT World Clock**, and add it, or test standalone with:

   ```bash
   plasmawindowed com.samuelmifta.orbit
   ```

To uninstall: `./scripts/uninstall.sh`.

## Build `.plasmoid` package

```bash
./scripts/build-release.sh
```

Generates `dist/orbit-plasma6-0.2.0.plasmoid` (with `metadata.json` at the archive root) and `dist/orbit-plasma6-0.2.0.plasmoid.sha256`.

## Checks

```bash
make test
make validate
```
