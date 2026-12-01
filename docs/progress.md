# Implementation progress

This file records delivered code separately from platform verification. It follows Windows → Fedora application → native Plasma widget → Android → iOS.

## First milestone: shared reliability and build baseline

- [x] Install frontend dependencies and retain package-lock.json.
- [x] Validate city timezones and coordinates independently.
- [x] Preserve legacy cities through versioned migration and backup-before-replacement.
- [x] Introduce stable identities for geographic places and Local.
- [x] Refresh the clock after resume and runtime device-timezone changes.
- [x] Correct multi-day date differences and retain DST/fractional-offset behavior.
- [x] Normalize accented search, add UTC, refresh offset search metadata.
- [x] Separate Local time from an explicitly selected weather location.
- [x] Validate weather, retain missing values, show units and observation age.
- [x] Cancel obsolete requests and retain labeled stale forecasts on refresh failure.
- [x] Make rings keyboard/touch operable and name settings controls.
- [x] Add city reordering, scoped recovery, and surfaced persistence errors.
- [x] Serialize native layout calls and restrict Windows effects to Windows.
- [x] Separate Windows/Linux packaging and add a production CSP.
- [x] Add unit and browser regression suites and a CI workflow.
- [x] Pass 33 unit regressions, 12 Chromium interaction checks, and application/tooling type checks with a production frontend build.
- [x] Keep idle clocks compact, make center activation explicit and retain weather state badges.
- [x] Add persistent top-left lock and pin controls; verify KDE keep-above enable/disable through the native helper.
- [x] Resize the visible area from all edges/corners with one-clock bounds and independent clock scale.
- [x] Capture browser-preview design references with documented mock-data provenance.
- [x] Compile Windows and generate its NSIS installer and standalone portable `.exe` in CI.
- [x] Build Fedora `.rpm`, Debian/Ubuntu `.deb`, and universal `.AppImage` Linux targets and automate GitHub Releases (`.github/workflows/release.yml`).
- [ ] Verify Windows installer and native desktop behavior.
- [x] Fedora 44 KDE installation and basic use confirmed (2026-11-25).
- [x] Retain the existing Cargo.lock from the GitHub repository.
- [x] Verify the retained Rust lockfile against the tray-enabled manifest with a locked Fedora native build.

## Windows completion

- [ ] Validate tray reveal and desktop restoration, including Win+D and Explorer restart.
- [ ] Define and implement explicit window modes where supported.
- [ ] Add optional autostart and single-instance handling.
- [ ] Add reset-to-visible-screen recovery and test monitor removal.
- [ ] Run native accessibility, DPI, installer and CSP checks.
- [ ] Capture actual Windows screenshots.

## Fedora completion

- [x] Install Rust and the WebKitGTK/GTK development prerequisites on Fedora 44.
- [x] Generate an RPM with populated application metadata and no Rust compiler warnings.
- [x] Confirm the native test window appears in the Fedora KDE session (user-reported smoke check).
- [x] Confirm compact activation, persistent weather and one-city resize/scroll behavior (user-reported check).
- [ ] Verify normal-window behavior, tray recovery and scaling on Wayland.
- [x] Confirm RPM installation and basic use on Fedora 44 KDE.
- [ ] Test RPM upgrades and removal, and installation on other Fedora versions.
- [x] Add user-supplied Fedora screenshots and crop their presentation to the rounded app window.
- [ ] Evaluate Flatpak after native behavior is validated.

## Plasma 6 widget

- [x] Prototype configurable QML clocks and the day-progress ring (`plasma-widget/`).
- [ ] Verify desktop/panel placement, resize and session restoration in a live Plasma 6 session.
- [x] Add four city slots, Kirigami configuration pages and optional per-city Open-Meteo weather.
- [x] Decide and document that Plasma widget settings (`KConfigXT`) are independent from the Tauri desktop app.
- [x] Package, document and unit-test the `.plasmoid` helper logic (`plasma-widget/tests/`).

## Android and iOS

- [ ] Adapt the full app for mobile layout, lifecycle, safe areas and touch.
- [ ] Prototype an Android RemoteViews/TextClock widget with independent weather updates.
- [ ] Test multiple widget instances, launcher resizing, reboot and battery restrictions.
- [ ] Establish the macOS/Xcode build environment for iOS.
- [ ] Prove selected-timezone accuracy in a WidgetKit prototype before committing to its ring/update design.
- [ ] Integrate and test the native extensions, signing and distribution.

## Release decisions

- [x] Publish Fedora 0.1.0 with its RPM, release notes and SHA-256 checksum (2026-11-26).
- [x] Automate 0.2.0 GitHub Releases for Windows (setup + portable `.exe`), Linux (`.deb`, `.AppImage`, `.rpm`), Plasma `.plasmoid`, and SHA-256 checksums.
- [ ] Choose the project's unified distribution license (Plasma widget uses MIT).
- [ ] Define the tested OS/version support matrix.
- [ ] Choose signing and update-delivery policies.
- [ ] Review provider attribution and commercial-use requirements for the intended distribution.
