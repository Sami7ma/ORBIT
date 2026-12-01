# Plasma 6 Widget QA Status (0.2.0)

## Verified

- `package/metadata.json` parses as valid JSON with version `0.2.0`.
- `package/contents/config/main.xml` parses as valid KConfigXT XML.
- `node tests/test-time.js` passes for TimeAPI payload parsing, 12/24h formatting, date formatting, day progress, and fractional UTC fallback.
- `node tests/test-weather.js` passes for WMO weather code descriptions and day/night symbols.
- `bash -n` passes on `scripts/install.sh`, `scripts/uninstall.sh`, and `scripts/build-release.sh`.
- `./scripts/build-release.sh` produces `orbit-plasma6-0.2.0.plasmoid` with `metadata.json` at archive root.

## Pending Plasma session verification

- Interactive placement on a Plasma 6 desktop/panel and live `kpackagetool6` / `plasmawindowed` session testing remain to be verified by a Fedora KDE Plasma 6 user.
