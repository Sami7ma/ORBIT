# ORBIT design notes

The included `design/reference-widget.png` is the image supplied for the first design pass.

## Reference elements carried into the widget

- Deep charcoal/black rounded glass panel.
- Four circular dark tracks in one horizontal row.
- A single warm yellow progress arc on each track.
- Fine low-contrast borders and restrained typography.
- A strong primary time readout under the ring row.

## Interaction model

Each ring is a selectable city. Its arc reports local day progress, not battery level. The selected city's time/date and optional current weather are shown in the bottom detail area. The panel representation contracts to a small pill with the primary clock.

## Motion

- The ring advances as the local second changes.
- A soft top-edge highlight breathes slowly.
- The weather glyph gently pulses while a valid weather reading is displayed.

Animation is intentionally subtle so the clock remains readable and unobtrusive on a desktop.
