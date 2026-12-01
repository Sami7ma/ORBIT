# ORBIT

A compact world clock for your desktop. ORBIT shows the time in your chosen cities as rings that move through the day, with optional weather and forecasts.

[Latest Releases](https://github.com/Sami7ma/ORBIT/releases) · [v0.2.0 Release](https://github.com/Sami7ma/ORBIT/releases/tag/v0.2.0) · [Roadmap](docs/progress.md)

![ORBIT displaying world clocks on Fedora KDE](docs/screenshots/fedora-overview-rounded.svg)

*ORBIT running on Fedora KDE.*

## Downloads & installation

Automated builds for every tagged release live on the [GitHub Releases](https://github.com/Sami7ma/ORBIT/releases) page (binaries are not committed into the source branch).

| Platform | Package | Install / Run |
| --- | --- | --- |
| **Windows (Installer)** | `ORBIT-0.2.0-windows-x64-setup.exe` | Run the installer (current user, no admin required) |
| **Windows (Portable, no install)** | `ORBIT-0.2.0-windows-x64-portable.exe` | Double-click and run directly with no installation |
| **Debian / Ubuntu / Mint** | `ORBIT-0.2.0-linux-amd64.deb` | `sudo apt install ./ORBIT-0.2.0-linux-amd64.deb` |
| **Linux (Universal AppImage)** | `ORBIT-0.2.0-linux-x86_64.AppImage` | `chmod +x` and run directly on any Linux desktop |
| **Fedora 44 / RHEL** | `ORBIT-0.2.0-linux-x86_64.rpm` | `sudo dnf install ./ORBIT-0.2.0-linux-x86_64.rpm` |
| **KDE Plasma 6 Widget** | `orbit-plasma6-0.2.0.plasmoid` | Native Plasma 6 widget in [`plasma-widget/`](plasma-widget/README.md) |

All binaries are unsigned; verify downloads against `SHA256SUMS.txt` or the matching `.sha256` file from the release assets (`sha256sum --check SHA256SUMS.txt --ignore-missing`).

### Install on Fedora

Download `ORBIT-0.2.0-linux-x86_64.rpm` from [GitHub Releases](https://github.com/Sami7ma/ORBIT/releases), then run:

```sh
cd ~/Downloads
sudo dnf install ./ORBIT-0.2.0-linux-x86_64.rpm
```

Open **ORBIT** from the application launcher, or run `orbit` in a terminal. To remove the application, run `sudo dnf remove ORBIT`.

### Install on Debian / Ubuntu

Download `ORBIT-0.2.0-linux-amd64.deb` from [GitHub Releases](https://github.com/Sami7ma/ORBIT/releases), then run:

```sh
cd ~/Downloads
sudo apt install ./ORBIT-0.2.0-linux-amd64.deb
```

### Install KDE Plasma 6 widget

See [plasma-widget/README.md](plasma-widget/README.md) to install `com.samuelmifta.orbit` into KDE Plasma 6 via `kpackagetool6` or `plasmawindowed`.

## Using ORBIT

- **Add and arrange cities:** Use the plus button and search for a city or timezone. Reorder your cities in the picker.
- **View details:** Click the center of a clock to see its date, time difference and forecast. Press Escape or move away to close it.
- **Resize and scroll:** Drag an edge or corner to change the visible area. Scroll to reach cities outside the window.
- **Lock and pin:** Use the controls in the top-left corner to lock the window in place or keep it above other windows.
- **Customize:** Open Settings to change the appearance, clock size, time format and weather units. Weather can be turned off. For Local weather, select a location in Settings or the clock details.

| Forecast | Appearance settings |
| --- | --- |
| ![Expanded New York clock with hourly forecast on Fedora](docs/screenshots/fedora-forecast-rounded.svg) | ![ORBIT appearance settings on Fedora](docs/screenshots/fedora-settings-rounded.svg) |

These screenshots were captured from the Fedora application. More examples and their provenance are in [verification](docs/testing.md#screenshot-provenance).

## Availability

| Platform | Status |
| --- | --- |
| Fedora 44 KDE, x86_64 | Tested RPM + automated CI release (`0.2.0`) |
| Debian / Ubuntu / AppImage | Automated `.deb` and `.AppImage` builds in CI (`0.2.0`) |
| Windows (Installer & Portable `.exe`) | Automated CI builds (`-setup.exe` and `-portable.exe`); native desktop verification pending |
| KDE Plasma 6 widget | Packaged QML widget in [`plasma-widget/`](plasma-widget/README.md); Plasma session verification pending |
| Android and iOS | Planned |

The detailed platform roadmap is in [progress](docs/progress.md).

## Develop and verify

ORBIT is built with Tauri, Rust, React and TypeScript. For the browser preview and frontend checks, use Node 22.13 or later:

```sh
npm ci
npm run dev
npm test
npm run build
```

For native prerequisites, packaging, browser tests, Plasma widget checks and platform checks, see [development](docs/development.md) and [verification](docs/testing.md). The clock and bundled city search work offline; optional weather and worldwide city search use [Open-Meteo](https://open-meteo.com/).

Report problems and suggest improvements through [GitHub Issues](https://github.com/Sami7ma/ORBIT/issues). Include your operating system, ORBIT version and steps to reproduce the issue.
